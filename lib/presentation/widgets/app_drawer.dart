import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:financeflow_app/l10n/app_localizations.dart'; // ← agregar import
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../data/providers/auth_provider.dart';
import '../../data/providers/theme_provider.dart';

class AppDrawer extends StatelessWidget {
  final String currentRoute;
  const AppDrawer({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!; // ← agregar
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final user = authProvider.currentUser;

    return Drawer(
      backgroundColor: AppColors.getScaffoldBg(isDark),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: AppStyles.getDrawerHeaderGradient(),
              ),
              currentAccountPicture: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.12),
                  child: Text(
                    user?.name.isNotEmpty == true
                        ? user!.name[0].toUpperCase()
                        : 'U',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              accountName: Text(
                user?.name ?? 'Usuario',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              accountEmail: Text(
                user?.email ?? 'usuario@financeflow.com',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
              ),
            ),
            // ← Títulos ahora vienen de l10n
            _buildDrawerItem(
              context,
              icon: Icons.dashboard_outlined,
              title: l10n.dashboard,
              route: AppRouter.home,
              isDark: isDark,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.swap_horiz_rounded,
              title: l10n.allTransactions,
              route: AppRouter.transactions,
              isDark: isDark,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.bar_chart_rounded,
              title: l10n.statistics,
              route: AppRouter.statistics,
              isDark: isDark,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.person_outline_rounded,
              title: l10n.profile,
              route: AppRouter.profile,
              isDark: isDark,
            ),
            const Spacer(),
            const Divider(color: Colors.white10, height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListTile(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                leading:
                    const Icon(Icons.logout_rounded, color: Colors.redAccent),
                title: Text( // ← sin const
                  l10n.logout,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      final dlgL10n = AppLocalizations.of(context)!; // ← nuevo contexto del dialog
                      return AlertDialog(
                        backgroundColor: AppColors.getCardBg(isDark),
                        title: Text(
                          dlgL10n.logoutConfirm,
                          style: TextStyle(
                              color: AppColors.getTextPrimary(isDark),
                              fontWeight: FontWeight.bold),
                        ),
                        content: Text(
                          dlgL10n.logoutConfirmDesc,
                          style: TextStyle(
                              color: AppColors.getTextSecondary(isDark)),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text(dlgL10n.cancel,
                                style: const TextStyle(color: Colors.grey)),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: () => Navigator.pop(context, true),
                            child: Text(dlgL10n.logout),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirm == true) {
                    if (context.mounted) {
                      await authProvider.logout();
                      if (context.mounted) {
                        Navigator.pushNamedAndRemoveUntil(
                            context, AppRouter.login, (route) => false);
                      }
                    }
                  }
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
    required bool isDark,
  }) {
    final isSelected = currentRoute == route;
    final activeColor = AppColors.getPrimary(isDark);
    final activeSecondary = AppColors.getSecondary(isDark);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor:
            isSelected ? activeColor.withValues(alpha: 0.15) : Colors.transparent,
        leading: Icon(
          icon,
          color: isSelected
              ? activeSecondary
              : (isDark ? Colors.grey[400] : Colors.grey[600]),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected
                ? AppColors.getTextPrimary(isDark)
                : (isDark ? Colors.grey[300] : Colors.grey[700]),
            fontWeight:
                isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          if (isSelected) {
            Navigator.pop(context);
          } else {
            Navigator.pop(context);
            Navigator.pushReplacementNamed(context, route);
          }
        },
      ),
    );
  }
}