import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/transaction_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final pathString = join(dbPath, 'financeflow.db');

    return await openDatabase(
      pathString,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE transactions (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        type TEXT NOT NULL,
        category TEXT NOT NULL,
        description TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        userId TEXT
      )
    ''');
  }

  // Insert a transaction
  Future<TransactionModel> insertTransaction(TransactionModel transaction) async {
    final db = await database;
    
    // Generate a unique ID if not present
    final id = transaction.id ?? DateTime.now().microsecondsSinceEpoch.toString();
    final transactionMap = transaction.toJson();
    transactionMap['id'] = id;
    
    // Ensure createdAt is populated
    if (transactionMap['createdAt'] == null) {
      transactionMap['createdAt'] = (transaction.createdAt ?? DateTime.now()).toIso8601String();
    }

    await db.insert(
      'transactions',
      transactionMap,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    return TransactionModel.fromJson(transactionMap);
  }

  // Get all transactions select *
  Future<List<TransactionModel>> getTransactions() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('transactions');

    return maps.map((map) => TransactionModel.fromJson(map)).toList(); //transforma sql a model
  }

  // Update a transaction
  Future<TransactionModel> updateTransaction(TransactionModel transaction) async {
    final db = await database;
    if (transaction.id == null) {
      throw Exception('El ID de la transacción es necesario para actualizar.');
    }

    final transactionMap = transaction.toJson();
    if (transactionMap['createdAt'] == null) {
      transactionMap['createdAt'] = (transaction.createdAt ?? DateTime.now()).toIso8601String();
    }
    //Update sql
    await db.update(
      'transactions',
      transactionMap,
      where: 'id = ?',
      whereArgs: [transaction.id],
    );

    return TransactionModel.fromJson(transactionMap);
  }

  // Delete a transaction 
  Future<void> deleteTransaction(String id) async {
    final db = await database;
    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
