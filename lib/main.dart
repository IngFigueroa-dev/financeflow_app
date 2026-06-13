import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'data/services/session_service.dart';
import 'data/services/api_service.dart';
import 'data/providers/theme_provider.dart';
import 'data/providers/locale_provider.dart';
import 'data/providers/auth_provider.dart';
import 'data/providers/transaction_provider.dart';
import 'presentation/auth/login/login_page.dart';
import 'presentation/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize date formatting for Colombian locale ('es_CO')
  await initializeDateFormatting('es_CO', null);
  await initializeDateFormatting('en_US', null);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionService = SessionService();
    final apiService = ApiService();

    return MultiProvider(
      providers: [
        Provider<SessionService>.value(value: sessionService),
        Provider<ApiService>.value(value: apiService),
        ChangeNotifierProvider<ThemeProvider>(
          create: (context) => ThemeProvider(),
        ),
        ChangeNotifierProvider<LocaleProvider>(
          create: (context) => LocaleProvider(),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(apiService, sessionService)..checkSession(),
        ),
        ChangeNotifierProvider<TransactionProvider>(
          create: (context) => TransactionProvider(apiService),
        ),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, child) {
          return MaterialApp(
            title: 'FinanceFlow',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            locale: localeProvider.locale,
            supportedLocales: const [
              Locale('es'),
              Locale('en'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const AuthGate(),
            routes: AppRouter.routes,
          );
        },
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    // Show splash screen while restoring session
    if (!auth.initialized) {
      final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
      return Scaffold(
        backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.account_balance_wallet_rounded,
                size: 72,
                color: isDark ? const Color(0xFF818CF8) : const Color(0xFF4F46E5),
              ),
              const SizedBox(height: 16),
              CircularProgressIndicator(
                color: isDark ? const Color(0xFF6366F1) : const Color(0xFF4F46E5),
              ),
            ],
          ),
        ),
      );
    }

    // Direct routing based on active session
    if (auth.isAuthenticated) {
      return const HomePage();
    } else {
      return const LoginPage();
    }
  }
}
