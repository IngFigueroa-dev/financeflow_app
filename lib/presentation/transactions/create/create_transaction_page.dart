import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/providers/auth_provider.dart';
import '../../../data/providers/theme_provider.dart';
import '../../../data/providers/transaction_provider.dart';

class CreateTransactionPage extends StatefulWidget {
  const CreateTransactionPage({super.key});

  @override
  State<CreateTransactionPage> createState() => _CreateTransactionPageState();
}

class _CreateTransactionPageState extends State<CreateTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _customCategoryController = TextEditingController();

  String _type = 'expense';
  String _selectedCategory = '';
  bool _isEditMode = false;
  TransactionModel? _editingTransaction;
  bool _showCustomCategory = false;
  DateTime _selectedDateTime = DateTime.now();

  final List<String> _incomeCategories = [
    'Salario',
    'Inversiones',
    'Ahorros',
    'Regalo',
    'Otros Ingresos',
  ];

  final List<String> _expenseCategories = [
    'Comida',
    'Transporte',
    'Servicios',
    'Salud',
    'Entretenimiento',
    'Ropa',
    'Otros Gastos',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final tx = ModalRoute.of(context)?.settings.arguments as TransactionModel?;
    if (tx != null && _editingTransaction == null) {
      _isEditMode = true;
      _editingTransaction = tx;
      _titleController.text = tx.title;
      _amountController.text = tx.amount % 1 == 0
          ? tx.amount.toInt().toString()
          : tx.amount.toString();
      _descriptionController.text = tx.description;
      _type = tx.type;
      _selectedDateTime = tx.createdAt ?? DateTime.now();

      final categories = _type == 'income' ? _incomeCategories : _expenseCategories;
      if (categories.contains(tx.category)) {
        _selectedCategory = tx.category;
      } else {
        _selectedCategory = _type == 'income' ? 'Otros Ingresos' : 'Otros Gastos';
        _showCustomCategory = true;
        _customCategoryController.text = tx.category;
      }
    } else if (_selectedCategory.isEmpty) {
      _selectedCategory = _type == 'income' ? _incomeCategories[0] : _expenseCategories[0];
    }
  }

  void _selectDateTime() async {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isDark = themeProvider.isDarkMode;

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: isDark
                ? const ColorScheme.dark(
                    primary: AppColors.darkPrimary,
                    onPrimary: Colors.white,
                    surface: AppColors.darkCardBg,
                    onSurface: Colors.white,
                  )
                : const ColorScheme.light(
                    primary: AppColors.lightPrimary,
                    onPrimary: Colors.white,
                    surface: AppColors.lightCardBg,
                    onSurface: AppColors.lightTextPrimary,
                  ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      if (!mounted) return;
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: isDark
                  ? const ColorScheme.dark(
                      primary: AppColors.darkPrimary,
                      onPrimary: Colors.white,
                      surface: AppColors.darkCardBg,
                      onSurface: Colors.white,
                    )
                  : const ColorScheme.light(
                      primary: AppColors.lightPrimary,
                      onPrimary: Colors.white,
                      surface: AppColors.lightCardBg,
                      onSurface: AppColors.lightTextPrimary,
                    ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null) {
        setState(() {
          _selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _descriptionController.dispose();
    _customCategoryController.dispose();
    super.dispose();
  }

  void _onTypeChanged(String newType) {
    setState(() {
      _type = newType;
      final categories = _type == 'income' ? _incomeCategories : _expenseCategories;
      _selectedCategory = categories[0];
      _showCustomCategory = false;
      _customCategoryController.clear();
    });
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final txProvider = Provider.of<TransactionProvider>(context, listen: false);
    final isDark = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;

    final userId = authProvider.currentUser?.id ?? '';
    final amount = double.tryParse(_amountController.text) ?? 0.0;

    String category = _selectedCategory;
    if (_showCustomCategory || category.startsWith('Otros')) {
      category = _customCategoryController.text.trim().isNotEmpty
          ? _customCategoryController.text.trim()
          : _selectedCategory;
    }

    try {
      if (_isEditMode) {
        final updatedTx = TransactionModel(
          id: _editingTransaction!.id,
          title: _titleController.text.trim(),
          amount: amount,
          type: _type,
          category: category,
          description: _descriptionController.text.trim(),
          createdAt: _selectedDateTime,
          userId: userId,
        );
        await txProvider.editTransaction(updatedTx, userId);
      } else {
        final newTx = TransactionModel(
          title: _titleController.text.trim(),
          amount: amount,
          type: _type,
          category: category,
          description: _descriptionController.text.trim(),
          createdAt: _selectedDateTime,
          userId: userId,
        );
        await txProvider.addTransaction(newTx, userId);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditMode ? l10n.movementUpdated : l10n.movementCreated),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) {
            final dlgL10n = AppLocalizations.of(context)!;
            return AlertDialog(
              backgroundColor: AppColors.getCardBg(isDark),
              title: Text(
                dlgL10n.error,
                style: TextStyle(color: AppColors.getTextPrimary(isDark), fontWeight: FontWeight.bold),
              ),
              content: Text(
                e.toString().replaceAll('Exception:', '').trim(),
                style: TextStyle(color: AppColors.getTextSecondary(isDark)),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(dlgL10n.accept, style: TextStyle(color: AppColors.getSecondary(isDark))),
                ),
              ],
            );
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final txProvider = Provider.of<TransactionProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final categories = _type == 'income' ? _incomeCategories : _expenseCategories;

    return Scaffold(
      backgroundColor: AppColors.getScaffoldBg(isDark),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          _isEditMode ? l10n.editMovement : l10n.createMovement,
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.getTextPrimary(isDark)),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.getTextPrimary(isDark)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: AppStyles.getAuthGradient(isDark),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Type Selector
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _onTypeChanged('income'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: _type == 'income'
                                  ? Colors.greenAccent.withValues(alpha: 0.15)
                                  : AppColors.getCardBg(isDark),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: _type == 'income'
                                    ? Colors.greenAccent.withValues(alpha: 0.6)
                                    : (isDark ? Colors.white10 : Colors.black12),
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.arrow_downward_rounded,
                                  color: _type == 'income'
                                      ? Colors.greenAccent
                                      : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  l10n.income,
                                  style: TextStyle(
                                    color: _type == 'income'
                                        ? Colors.greenAccent
                                        : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _onTypeChanged('expense'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: _type == 'expense'
                                  ? Colors.redAccent.withValues(alpha: 0.15)
                                  : AppColors.getCardBg(isDark),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: _type == 'expense'
                                    ? Colors.redAccent.withValues(alpha: 0.6)
                                    : (isDark ? Colors.white10 : Colors.black12),
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.arrow_upward_rounded,
                                  color: _type == 'expense'
                                      ? Colors.redAccent
                                      : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  l10n.expense,
                                  style: TextStyle(
                                    color: _type == 'expense'
                                        ? Colors.redAccent
                                        : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Title Field
                  TextFormField(
                    controller: _titleController,
                    style: TextStyle(color: AppColors.getTextPrimary(isDark)),
                    decoration: AppStyles.getFieldDecoration(
                      labelText: l10n.concept,
                      isDark: isDark,
                      prefixIcon: Icon(Icons.edit_note_rounded, color: isDark ? Colors.white54 : Colors.black45),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return l10n.conceptRequired;
                      if (value.trim().length < 3) return l10n.conceptMin;
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Amount Field
                  TextFormField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: TextStyle(color: AppColors.getTextPrimary(isDark)),
                    decoration: AppStyles.getFieldDecoration(
                      labelText: l10n.amount,
                      isDark: isDark,
                      prefixIcon: Icon(Icons.attach_money_rounded, color: isDark ? Colors.white54 : Colors.black45),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return l10n.amountRequired;
                      final val = double.tryParse(value);
                      if (val == null || val <= 0) return l10n.amountInvalid;
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Category Dropdown
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    dropdownColor: AppColors.getCardBg(isDark),
                    style: TextStyle(color: AppColors.getTextPrimary(isDark)),
                    decoration: AppStyles.getFieldDecoration(
                      labelText: l10n.category,
                      isDark: isDark,
                      prefixIcon: Icon(Icons.category_outlined, color: isDark ? Colors.white54 : Colors.black45),
                    ),
                    items: categories.map((cat) {
                      return DropdownMenuItem<String>(
                        value: cat,
                        child: Text(cat),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedCategory = val ?? '';
                        _showCustomCategory = _selectedCategory.startsWith('Otros');
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  // Custom Category Field
                  if (_showCustomCategory) ...[
                    TextFormField(
                      controller: _customCategoryController,
                      style: TextStyle(color: AppColors.getTextPrimary(isDark)),
                      decoration: AppStyles.getFieldDecoration(
                        labelText: l10n.customCategory,
                        isDark: isDark,
                        prefixIcon: Icon(Icons.edit_attributes_outlined, color: isDark ? Colors.white54 : Colors.black45),
                      ),
                      validator: (value) {
                        if (_showCustomCategory && (value == null || value.trim().isEmpty)) {
                          return l10n.categoryRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Description Field
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    style: TextStyle(color: AppColors.getTextPrimary(isDark)),
                    decoration: AppStyles.getFieldDecoration(
                      labelText: l10n.description,
                      isDark: isDark,
                      prefixIcon: Icon(Icons.description_outlined, color: isDark ? Colors.white54 : Colors.black45),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // DateTime Picker Field
                  InkWell(
                    onTap: _selectDateTime,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.05)
                            : Colors.black.withValues(alpha: 0.03),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today_rounded, color: isDark ? Colors.white54 : Colors.black45),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.dateTime,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.getTextSecondary(isDark),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  DateFormat('dd MMMM yyyy, hh:mm a', 'es').format(_selectedDateTime),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.getTextPrimary(isDark),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.edit_calendar_rounded, color: AppColors.getSecondary(isDark), size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Submit Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.getPrimary(isDark),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                    ),
                    onPressed: txProvider.isLoading ? null : _submit,
                    child: txProvider.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            _isEditMode ? l10n.update : l10n.save,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
