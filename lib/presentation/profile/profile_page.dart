import 'package:flutter/material.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../data/providers/auth_provider.dart';
import '../../data/providers/locale_provider.dart';
import '../../data/providers/theme_provider.dart';
import '../widgets/app_drawer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final user = authProvider.currentUser;

    return Scaffold(
      backgroundColor: AppColors.getScaffoldBg(isDark),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.profile,
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.getTextPrimary(isDark)),
        ),
        iconTheme: IconThemeData(color: AppColors.getTextPrimary(isDark)),
      ),
      drawer: const AppDrawer(currentRoute: AppRouter.profile),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ─── User Profile Card ───
            Container(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              decoration: AppStyles.getCardDecoration(isDark),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.getSecondary(isDark),
                        width: 2,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.getPrimary(isDark).withValues(alpha: 0.15),
                      child: Text(
                        user?.name.isNotEmpty == true ? user!.name[0].toUpperCase() : 'U',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: AppColors.getTextPrimary(isDark),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user?.name ?? 'Usuario',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.getTextPrimary(isDark),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    user?.email ?? 'correo@ejemplo.com',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.getTextSecondary(isDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ─── Preferences Section ───
            Text(
              l10n.preferences,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.getTextSecondary(isDark),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: AppStyles.getCardDecoration(isDark),
              child: Column(
                children: [
                  // ── Theme toggle ──
                  _buildSettingsTile(
                    isDark: isDark,
                    leading: Icon(
                      isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                      color: isDark ? Colors.amberAccent : Colors.indigo,
                      size: 22,
                    ),
                    title: l10n.theme,
                    subtitle: isDark ? l10n.darkMode : l10n.lightMode,
                    trailing: Switch.adaptive(
                      value: isDark,
                      activeThumbColor: Colors.white,
                      activeTrackColor: AppColors.getPrimary(isDark),
                      onChanged: (_) => themeProvider.toggleTheme(),
                    ),
                  ),

                  Divider(height: 1, color: isDark ? Colors.white10 : Colors.black12),

                  // ── Language toggle ──
                  _buildSettingsTile(
                    isDark: isDark,
                    leading: Icon(
                      Icons.language_rounded,
                      color: AppColors.getSecondary(isDark),
                      size: 22,
                    ),
                    title: l10n.language,
                    subtitle: localeProvider.isSpanish ? l10n.spanish : l10n.english,
                    trailing: GestureDetector(
                      onTap: () => localeProvider.toggleLocale(),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.getPrimary(isDark).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.getPrimary(isDark).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              localeProvider.isSpanish ? '🇨🇴 ES' : '🇺🇸 EN',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.getPrimary(isDark),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.swap_horiz_rounded, size: 16, color: AppColors.getPrimary(isDark)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // ─── Logout Button ───
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
                foregroundColor: Colors.redAccent,
                side: const BorderSide(color: Colors.redAccent, width: 1),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              icon: const Icon(Icons.logout_rounded, size: 20),
              label: Text(
                l10n.logout,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: AppColors.getCardBg(isDark),
                    title: Text(
                      l10n.logoutConfirm,
                      style: TextStyle(color: AppColors.getTextPrimary(isDark), fontWeight: FontWeight.bold),
                    ),
                    content: Text(
                      l10n.logoutConfirmDesc,
                      style: TextStyle(color: AppColors.getTextSecondary(isDark)),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(l10n.logout),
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
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required bool isDark,
    required Widget leading,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(10),
            ),
            child: leading,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white38 : Colors.black38,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
