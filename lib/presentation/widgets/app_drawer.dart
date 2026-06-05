import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
            // Drawer Header
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: AppStyles.getDrawerHeaderGradient(),
              ),
              currentAccountPicture: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.12),
                  child: Text(
                    user?.name.isNotEmpty == true ? user!.name[0].toUpperCase() : 'U',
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
                style: TextStyle(color: Colors.white.withOpacity(0.6)),
              ),
            ),
            // Navigation Items
            _buildDrawerItem(
              context,
              icon: Icons.dashboard_outlined,
              title: 'Inicio',
              route: AppRouter.home,
              isDark: isDark,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.swap_horiz_rounded,
              title: 'Movimientos',
              route: AppRouter.transactions,
              isDark: isDark,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.bar_chart_rounded,
              title: 'Estadísticas',
              route: AppRouter.statistics,
              isDark: isDark,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.person_outline_rounded,
              title: 'Perfil',
              route: AppRouter.profile,
              isDark: isDark,
            ),
            const Spacer(),
            const Divider(color: Colors.white10, height: 1),
            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                title: const Text(
                  'Cerrar sesión',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: AppColors.getCardBg(isDark),
                      title: Text(
                        'Cerrar sesión',
                        style: TextStyle(color: AppColors.getTextPrimary(isDark), fontWeight: FontWeight.bold),
                      ),
                      content: Text(
                        '¿Estás seguro de que deseas cerrar tu sesión en FinanceFlow?',
                        style: TextStyle(color: AppColors.getTextSecondary(isDark)),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Cerrar sesión'),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    if (context.mounted) {
                      await authProvider.logout();
                      if (context.mounted) {
                        Navigator.pushNamedAndRemoveUntil(context, AppRouter.login, (route) => false);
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: isSelected ? activeColor.withOpacity(0.15) : Colors.transparent,
        leading: Icon(
          icon,
          color: isSelected ? activeSecondary : (isDark ? Colors.grey[400] : Colors.grey[600]),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? AppColors.getTextPrimary(isDark) : (isDark ? Colors.grey[300] : Colors.grey[700]),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          if (isSelected) {
            Navigator.pop(context); // just close drawer
          } else {
            Navigator.pop(context); // close drawer first
            Navigator.pushReplacementNamed(context, route);
          }
        },
      ),
    );
  }
}
