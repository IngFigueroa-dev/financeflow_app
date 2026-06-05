class TransactionModel {
  final String? id;
  final DateTime? createdAt;
  final String title;
  final double amount;
  final String type; // 'income' o 'expense'
  final String category;
  final String description;
  final String? userId; // Asocia la transacción con un usuario específico

  TransactionModel({
    this.id,
    this.createdAt,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.description,
    this.userId,
  });

  bool get isIncome => type == 'income';
  bool get isExpense => type == 'expense';

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    double parsedAmount = 0.0;
    if (json['amount'] != null) {
      parsedAmount = double.tryParse(json['amount'].toString()) ?? 0.0;
    }

    // Normalización inteligente del tipo
    String rawType = (json['type'] as String? ?? 'expense').toLowerCase().trim();
    String parsedType = 'expense';
    
    if (rawType == 'income' || 
        rawType == 'ingreso' || 
        rawType == 'entrada' || 
        rawType == 'deposito' || 
        rawType == 'deposit' || 
        rawType == 'ahorro') {
      parsedType = 'income';
    } else if (rawType == 'expense' || 
               rawType == 'egreso' || 
               rawType == 'gasto' || 
               rawType == 'salida' || 
               rawType == 'retiro' || 
               rawType == 'withdrawal' || 
               rawType == 'compra') {
      parsedType = 'expense';
    } else {
      if (rawType.startsWith('i') || 
          rawType.startsWith('d') || 
          rawType.startsWith('s') || 
          rawType.startsWith('a')) {
        parsedType = 'income';
      } else {
        parsedType = 'expense';
      }
    }

    return TransactionModel(
      id: json['id']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'].toString())
          : null,
      title: json['title'] as String? ?? '',
      amount: parsedAmount,
      type: parsedType,
      category: json['category'] as String? ?? 'General',
      description: json['description'] as String? ?? '',
      userId: json['userId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'title': title,
      'amount': amount,
      'type': type,
      'category': category,
      'description': description,
    };
    if (id != null) {
      data['id'] = id;
    }
    if (createdAt != null) {
      data['createdAt'] = createdAt!.toIso8601String();
    }
    if (userId != null) {
      data['userId'] = userId;
    }
    return data;
  }
}
