import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/providers/auth_provider.dart';
import '../../../data/providers/theme_provider.dart';
import '../../../data/providers/transaction_provider.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/transaction_card.dart';

class TransactionListPage extends StatefulWidget {
  const TransactionListPage({super.key});

  @override
  State<TransactionListPage> createState() => _TransactionListPageState();
}

class _TransactionListPageState extends State<TransactionListPage> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<TransactionProvider>(context, listen: false);
      provider.setSearchQuery('');
      provider.setFilter(TransactionFilterType.all);
      provider.loadTransactions();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
    final filteredTxs = txProvider.getFilteredTransactions(userId);

    return Scaffold(
      backgroundColor: AppColors.getScaffoldBg(isDark),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.allTransactions,
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.getTextPrimary(isDark)),
        ),
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.getTextPrimary(isDark)),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        iconTheme: IconThemeData(color: AppColors.getTextPrimary(isDark)),
      ),
      drawer: const AppDrawer(currentRoute: AppRouter.transactions),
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
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextFormField(
                controller: _searchController,
                style: TextStyle(color: AppColors.getTextPrimary(isDark)),
                decoration: InputDecoration(
                  hintText: l10n.searchTransactions,
                  hintStyle: TextStyle(color: AppColors.getTextSecondary(isDark).withValues(alpha: 0.5)),
                  prefixIcon: Icon(Icons.search_rounded, color: isDark ? Colors.white54 : Colors.black45),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear_rounded, color: isDark ? Colors.white54 : Colors.black45),
                          onPressed: () {
                            _searchController.clear();
                            txProvider.setSearchQuery('');
                            setState(() {});
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.getCardBg(isDark),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.getPrimary(isDark), width: 1.5),
                  ),
                ),
                onChanged: (val) {
                  txProvider.setSearchQuery(val);
                  setState(() {});
                },
              ),
            ),

            // Filter Chips
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  _buildFilterChip(
                    label: l10n.filterAll,
                    filterType: TransactionFilterType.all,
                    activeFilter: txProvider.activeFilter,
                    onPressed: () => txProvider.setFilter(TransactionFilterType.all),
                    isDark: isDark,
                  ),
                  const SizedBox(width: 10),
                  _buildFilterChip(
                    label: l10n.filterIncome,
                    filterType: TransactionFilterType.income,
                    activeFilter: txProvider.activeFilter,
                    onPressed: () => txProvider.setFilter(TransactionFilterType.income),
                    activeColor: Colors.greenAccent,
                    isDark: isDark,
                  ),
                  const SizedBox(width: 10),
                  _buildFilterChip(
                    label: l10n.filterExpense,
                    filterType: TransactionFilterType.expense,
                    activeFilter: txProvider.activeFilter,
                    onPressed: () => txProvider.setFilter(TransactionFilterType.expense),
                    activeColor: Colors.redAccent,
                    isDark: isDark,
                  ),
                ],
              ),
            ),

            // Transactions list
            Expanded(
              child: txProvider.isLoading && txProvider.allTransactions.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(color: AppColors.getPrimary(isDark)),
                    )
                  : filteredTxs.isEmpty
                      ? EmptyState(
                          message: txProvider.searchQuery.isNotEmpty
                              ? l10n.noResultsDesc
                              : l10n.noRecordsInCategory,
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(bottom: 80.0),
                          itemCount: filteredTxs.length,
                          itemBuilder: (context, index) {
                            final tx = filteredTxs[index];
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required TransactionFilterType filterType,
    required TransactionFilterType activeFilter,
    required VoidCallback onPressed,
    required bool isDark,
    Color activeColor = const Color(0xFF818CF8),
  }) {
    final isSelected = filterType == activeFilter;

    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? activeColor.withValues(alpha: 0.15) : AppColors.getCardBg(isDark),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? activeColor.withValues(alpha: 0.5)
                  : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05)),
              width: 1,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? activeColor : AppColors.getTextSecondary(isDark),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}
