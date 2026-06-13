import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../data/providers/auth_provider.dart';
import '../../data/providers/theme_provider.dart';
import '../../data/providers/transaction_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/balance_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/transaction_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TransactionProvider>(context, listen: false).loadTransactions();
    });
  }

  Future<void> _refreshData() async {
    await Provider.of<TransactionProvider>(context, listen: false).loadTransactions();
  }

  void _confirmDelete(String id) async {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;
    final l10n = AppLocalizations.of(context)!;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        final dlgL10n = AppLocalizations.of(context)!;
        return AlertDialog(
          backgroundColor: AppColors.getCardBg(isDark),
          title: Text(
            dlgL10n.deleteConfirm,
            style: TextStyle(color: AppColors.getTextPrimary(isDark), fontWeight: FontWeight.bold),
          ),
          content: Text(
            dlgL10n.deleteConfirmDesc,
            style: TextStyle(color: AppColors.getTextSecondary(isDark)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(dlgL10n.cancel, style: const TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => Navigator.pop(context, true),
              child: Text(dlgL10n.delete),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      if (!mounted) return;
      try {
        await Provider.of<TransactionProvider>(context, listen: false).deleteTransaction(id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.movementDeleted),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${l10n.errorDeleting}: ${e.toString()}'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final txProvider = Provider.of<TransactionProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    final user = authProvider.currentUser;
    final userId = user?.id ?? '';

    final totalIncome = txProvider.getTotalIncome(userId);
    final totalExpense = txProvider.getTotalExpense(userId);
    final totalBalance = txProvider.getTotalBalance(userId);

    final userTxs = txProvider.getFilteredTransactions(userId);
    final recentTxs = userTxs.take(5).toList();

    return Scaffold(
      backgroundColor: AppColors.getScaffoldBg(isDark),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.appTitle,
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.getTextPrimary(isDark)),
        ),
        iconTheme: IconThemeData(color: AppColors.getTextPrimary(isDark)),
      ),
      drawer: const AppDrawer(currentRoute: AppRouter.home),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.getPrimary(isDark),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.transactionForm);
        },
        child: const Icon(Icons.add, size: 28),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        backgroundColor: AppColors.getCardBg(isDark),
        color: AppColors.getPrimary(isDark),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 80.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User greeting
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.hello,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.getTextSecondary(isDark),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      user?.name ?? 'Usuario',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.getTextPrimary(isDark),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Balance Card Widget
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: BalanceCard(
                  balance: totalBalance,
                  income: totalIncome,
                  expense: totalExpense,
                ),
              ),
              const SizedBox(height: 32),

              // Title and "Ver todos" link
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.recentMovements,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.getTextPrimary(isDark),
                        letterSpacing: 0.5,
                      ),
                    ),
                    if (userTxs.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRouter.transactions);
                        },
                        child: Text(
                          l10n.viewAll,
                          style: TextStyle(
                            color: AppColors.getSecondary(isDark),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Recent list content
              if (txProvider.isLoading && txProvider.allTransactions.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40.0),
                    child: CircularProgressIndicator(color: AppColors.getPrimary(isDark)),
                  ),
                )
              else if (userTxs.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: EmptyState(message: l10n.startRecording),
                )
              else ...[
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: recentTxs.length,
                  itemBuilder: (context, index) {
                    final tx = recentTxs[index];
                    return TransactionCard(
                      transaction: tx,
                      onEdit: () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.transactionForm,
                          arguments: tx,
                        );
                      },
                      onDelete: () => _confirmDelete(tx.id!),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
