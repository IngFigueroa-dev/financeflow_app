import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../services/api_service.dart';

enum TransactionFilterType { all, income, expense }

class TransactionProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<TransactionModel> _allTransactions = [];
  bool _isLoading = false;
  String? _errorMessage;
  
  TransactionFilterType _activeFilter = TransactionFilterType.all;
  String _searchQuery = '';

  TransactionProvider(this._apiService);

  List<TransactionModel> get allTransactions => _allTransactions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  TransactionFilterType get activeFilter => _activeFilter;
  String get searchQuery => _searchQuery;

  void setFilter(TransactionFilterType filter) {
    _activeFilter = filter;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<TransactionModel> _getUserTransactions(String currentUserId) {
    return _allTransactions.where((t) {
      return t.userId == null || t.userId == currentUserId;
    }).toList();
  }

  List<TransactionModel> getFilteredTransactions(String currentUserId) {
    List<TransactionModel> userList = _getUserTransactions(currentUserId);
    
    userList.sort((a, b) {
      if (a.createdAt == null) return 1;
      if (b.createdAt == null) return -1;
      return b.createdAt!.compareTo(a.createdAt!);
    });

    if (_activeFilter == TransactionFilterType.income) {
      userList = userList.where((t) => t.isIncome).toList();
    } else if (_activeFilter == TransactionFilterType.expense) {
      userList = userList.where((t) => t.isExpense).toList();
    }

    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      userList = userList.where((t) {
        final titleMatch = t.title.toLowerCase().contains(query);
        final categoryMatch = t.category.toLowerCase().contains(query);
        return titleMatch || categoryMatch;
      }).toList();
    }

    return userList;
  }

  double getTotalIncome(String currentUserId) {
    return _getUserTransactions(currentUserId)
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }  //fold es como un acumulador

  double getTotalExpense(String currentUserId) {
    return _getUserTransactions(currentUserId)
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getTotalBalance(String currentUserId) {
    return getTotalIncome(currentUserId) - getTotalExpense(currentUserId);
  }

  Map<String, double> getCategoryExpenses(String currentUserId) {
    final Map<String, double> categorySums = {};
    final expenseTransactions = _getUserTransactions(currentUserId).where((t) => t.isExpense);
    
    for (var t in expenseTransactions) {
      final category = t.category.trim().isNotEmpty ? t.category.trim() : 'General';
      categorySums[category] = (categorySums[category] ?? 0.0) + t.amount;
    }
    return categorySums;
  }

  Map<String, double> getCategoryIncomes(String currentUserId) {
    final Map<String, double> categorySums = {};
    final incomeTransactions = _getUserTransactions(currentUserId).where((t) => t.isIncome);
    
    for (var t in incomeTransactions) {
      final category = t.category.trim().isNotEmpty ? t.category.trim() : 'General';
      categorySums[category] = (categorySums[category] ?? 0.0) + t.amount;
    }
    return categorySums;
  }

  Future<void> loadTransactions() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _allTransactions = await _apiService.getTransactions();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTransaction(TransactionModel transaction, String currentUserId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final transactionWithUser = TransactionModel(
        title: transaction.title,
        amount: transaction.amount,
        type: transaction.type,
        category: transaction.category,
        description: transaction.description,
        createdAt: transaction.createdAt ?? DateTime.now(),
        userId: currentUserId,
      );

      final newTx = await _apiService.createTransaction(transactionWithUser);
      _allTransactions.add(newTx);
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> editTransaction(TransactionModel transaction, String currentUserId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final transactionWithUser = TransactionModel(
        id: transaction.id,
        title: transaction.title,
        amount: transaction.amount,
        type: transaction.type,
        category: transaction.category,
        description: transaction.description,
        createdAt: transaction.createdAt ?? DateTime.now(),
        userId: currentUserId,
      );

      final updatedTx = await _apiService.updateTransaction(transactionWithUser);
      final index = _allTransactions.indexWhere((t) => t.id == transaction.id);
      if (index != -1) {
        _allTransactions[index] = updatedTx;
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteTransaction(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _apiService.deleteTransaction(id);
      _allTransactions.removeWhere((t) => t.id == id);
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
