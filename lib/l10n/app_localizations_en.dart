// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FinanceFlow';

  @override
  String get preferences => 'Preferences';

  @override
  String get appTagline => 'Manage your finances intelligently';

  @override
  String get loginTitle => 'Sign In';

  @override
  String get registerTitle => 'Sign Up';

  @override
  String get email => 'Email address';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get name => 'Full name';

  @override
  String get loginButton => 'Sign In';

  @override
  String get registerButton => 'Create Account';

  @override
  String get noAccount => 'Don\'t have an account? ';

  @override
  String get signUp => 'Sign up';

  @override
  String get haveAccount => 'Already have an account? ';

  @override
  String get signIn => 'Sign in';

  @override
  String get loginSuccess => 'Login successful!';

  @override
  String get loginError => 'Login Error';

  @override
  String get emailRequired => 'Enter your email address';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get passwordRequired => 'Enter your password';

  @override
  String get passwordMin => 'Password must be at least 6 characters';

  @override
  String get nameRequired => 'Enter your name';

  @override
  String get nameMin => 'Name must be at least 3 characters';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get dashboard => 'Home';

  @override
  String get statistics => 'Statistics';

  @override
  String get allTransactions => 'View All';

  @override
  String get profile => 'Profile';

  @override
  String get createMovement => 'Create Transaction';

  @override
  String get editMovement => 'Edit Transaction';

  @override
  String get income => 'Income';

  @override
  String get expense => 'Expense';

  @override
  String get concept => 'Name / Concept';

  @override
  String get amount => 'Amount (\$)';

  @override
  String get category => 'Category';

  @override
  String get customCategory => 'Specify custom category';

  @override
  String get description => 'Description (Optional)';

  @override
  String get dateTime => 'Transaction date and time';

  @override
  String get save => 'Save transaction';

  @override
  String get update => 'Update record';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get accept => 'Accept';

  @override
  String get understood => 'Got it';

  @override
  String get currentBalance => 'Current Balance';

  @override
  String get totalIncome => 'Income';

  @override
  String get totalExpense => 'Expenses';

  @override
  String get calendarMovements => 'Transaction Calendar';

  @override
  String get flowComparison => 'Flow Comparison';

  @override
  String get expenseByCategory => 'Expenses by Category';

  @override
  String get searchTransactions => 'Search transactions...';

  @override
  String get filterAll => 'All';

  @override
  String get filterIncome => 'Income';

  @override
  String get filterExpense => 'Expenses';

  @override
  String get noTransactions => 'No transactions yet';

  @override
  String get noTransactionsDesc =>
      'Create your first financial transaction to start tracking.';

  @override
  String get noResults => 'No results';

  @override
  String get noResultsDesc => 'No transactions found matching your search.';

  @override
  String get swipeToDelete => 'Swipe to delete';

  @override
  String get swipeToEdit => 'Swipe to edit';

  @override
  String get deleteConfirm => 'Delete transaction?';

  @override
  String get deleteConfirmDesc => 'This action cannot be undone.';

  @override
  String get movementCreated => 'Transaction created successfully.';

  @override
  String get movementUpdated => 'Transaction updated successfully.';

  @override
  String get movementDeleted => 'Transaction deleted.';

  @override
  String get error => 'Error';

  @override
  String get logout => 'Sign Out';

  @override
  String get logoutConfirm => 'Sign out?';

  @override
  String get logoutConfirmDesc => 'You will need to sign in again.';

  @override
  String get userInfo => 'User information';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get lightMode => 'Light mode';

  @override
  String get spanish => 'Spanish';

  @override
  String get english => 'English';

  @override
  String get recentMovements => 'Recent Transactions';

  @override
  String get viewAll => 'View all';

  @override
  String get noRecentMovements => 'No recent transactions';

  @override
  String get conceptRequired => 'Enter a concept';

  @override
  String get conceptMin => 'Must be at least 3 characters';

  @override
  String get amountRequired => 'Enter an amount';

  @override
  String get amountInvalid => 'Enter a valid amount greater than 0';

  @override
  String get categoryRequired => 'Write the category name';

  @override
  String dayMovements(String date) {
    return 'Transactions for $date';
  }

  @override
  String greeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get hello => 'Hello,';

  @override
  String get deleteConfirmDescFull => 'This action cannot be undone.';

  @override
  String get startRecording =>
      'Start recording your income and expenses by pressing the \"+\" button in the bottom corner.';

  @override
  String get noRecordsInCategory => 'No records in this category yet.';

  @override
  String get errorDeleting => 'Error deleting';

  @override
  String get recordsOf => 'Records of';
}
