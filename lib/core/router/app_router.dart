import 'package:flutter/material.dart';
import '../../presentation/auth/login/login_page.dart';
import '../../presentation/auth/register/register_page.dart';
import '../../presentation/home/home_page.dart';
import '../../presentation/transactions/list/transaction_list_page.dart';
import '../../presentation/transactions/create/create_transaction_page.dart';
import '../../presentation/statistics/statistics_page.dart';
import '../../presentation/profile/profile_page.dart';

class AppRouter {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/dashboard';
  static const String transactions = '/transactions';
  static const String transactionForm = '/transaction-form';
  static const String statistics = '/statistics';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes {
    return {
      login: (context) => const LoginPage(),
      register: (context) => const RegisterPage(),
      home: (context) => const HomePage(),
      transactions: (context) => const TransactionListPage(),
      transactionForm: (context) => const CreateTransactionPage(),
      statistics: (context) => const StatisticsPage(),
      profile: (context) => const ProfilePage(),
    };
  }
}
