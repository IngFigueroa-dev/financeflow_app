import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../models/user_model.dart';
import '../models/transaction_model.dart';

class ApiService {
  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
      };

  // --- RECURSO USUARIOS ---

  // Registrar un usuario
  Future<UserModel> registerUser(UserModel user) async {
    const baseUrl = AppConstants.mockApiUrl;
    final checkUri = Uri.parse('$baseUrl/users');
    print('[ApiService] GET check email -> $checkUri');
    try {
      final responseCheck = await http.get(checkUri, headers: _headers);
      if (responseCheck.statusCode == 200) {
        final List<dynamic> usersJson = jsonDecode(responseCheck.body);
        final emailExists = usersJson.any((u) => 
          u['email']?.toString().toLowerCase() == user.email.toLowerCase()
        );
        if (emailExists) {
          throw Exception('El correo electrónico ya está registrado.');
        }
      }
    } catch (e) {
      if (e.toString().contains('El correo electrónico')) rethrow;
    }

    final uri = Uri.parse('$baseUrl/users');
    print('[ApiService] POST register user -> $uri');
    final response = await http.post(
      uri,
      headers: _headers,
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 201) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al registrar usuario: ${response.statusCode}');
    }
  }

  // Validar credenciales de usuario (Login)
  Future<UserModel> loginUser(String email, String password) async {
    const baseUrl = AppConstants.mockApiUrl;
    final uri = Uri.parse('$baseUrl/users');
    print('[ApiService] GET login user -> $uri');
    
    final response = await http.get(uri, headers: _headers);
    if (response.statusCode == 200) {
      final List<dynamic> usersJson = jsonDecode(response.body);
      for (var u in usersJson) {
        final currentEmail = u['email']?.toString().toLowerCase();
        final currentPassword = u['password']?.toString();
        if (currentEmail == email.toLowerCase() && currentPassword == password) {
          return UserModel.fromJson(u);
        }
      }
      throw Exception('Credenciales incorrectas o usuario no encontrado.');
    } else {
      throw Exception('Error al conectar con el servidor: ${response.statusCode}');
    }
  }

  // --- RECURSO TRANSACCIONES ---

  // Obtener la lista completa de movimientos
  Future<List<TransactionModel>> getTransactions() async {
    const baseUrl = AppConstants.mockApiUrl;
    final uri = Uri.parse('$baseUrl/transactions');
    print('[ApiService] GET transactions -> $uri');

    final response = await http.get(uri, headers: _headers);
    if (response.statusCode == 200) {
      final List<dynamic> listJson = jsonDecode(response.body);
      return listJson.map((item) => TransactionModel.fromJson(item)).toList();
    } else {
      throw Exception('Error al obtener movimientos: ${response.statusCode}');
    }
  }

  // Crear un nuevo movimiento
  Future<TransactionModel> createTransaction(TransactionModel transaction) async {
    const baseUrl = AppConstants.mockApiUrl;
    final uri = Uri.parse('$baseUrl/transactions');
    print('[ApiService] POST create transaction -> $uri');

    final response = await http.post(
      uri,
      headers: _headers,
      body: jsonEncode(transaction.toJson()),
    );

    if (response.statusCode == 201) {
      return TransactionModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al crear movimiento: ${response.statusCode}');
    }
  }

  // Actualizar un movimiento existente
  Future<TransactionModel> updateTransaction(TransactionModel transaction) async {
    if (transaction.id == null) {
      throw Exception('El ID del movimiento es necesario para actualizar.');
    }
    const baseUrl = AppConstants.mockApiUrl;
    final uri = Uri.parse('$baseUrl/transactions/${transaction.id}');
    print('[ApiService] PUT update transaction -> $uri');

    final response = await http.put(
      uri,
      headers: _headers,
      body: jsonEncode(transaction.toJson()),
    );

    if (response.statusCode == 200) {
      return TransactionModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al actualizar movimiento: ${response.statusCode}');
    }
  }

  // Eliminar un movimiento
  Future<void> deleteTransaction(String id) async {
    const baseUrl = AppConstants.mockApiUrl;
    final uri = Uri.parse('$baseUrl/transactions/$id');
    print('[ApiService] DELETE transaction -> $uri');

    final response = await http.delete(uri, headers: _headers);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar movimiento: ${response.statusCode}');
    }
  }
}
