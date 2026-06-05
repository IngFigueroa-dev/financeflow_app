import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../core/constants/app_constants.dart';

class SessionService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Guardar datos de sesión del usuario
  Future<void> saveSession({
    required String token,
    required String email,
    required String name,
  }) async {
    await _storage.write(key: AppConstants.keyUserToken, value: token);
    await _storage.write(key: AppConstants.keyUserEmail, value: email);
    await _storage.write(key: AppConstants.keyUserName, value: name);
  }

  // Eliminar sesión al cerrar sesión
  Future<void> clearSession() async {
    await _storage.delete(key: AppConstants.keyUserToken);
    await _storage.delete(key: AppConstants.keyUserEmail);
    await _storage.delete(key: AppConstants.keyUserName);
  }

  // Comprobar si existe una sesión activa
  Future<bool> hasSession() async {
    final token = await _storage.read(key: AppConstants.keyUserToken);
    return token != null;
  }

  // Obtener los datos almacenados de la sesión
  Future<Map<String, String?>> getSessionData() async {
    final token = await _storage.read(key: AppConstants.keyUserToken);
    final email = await _storage.read(key: AppConstants.keyUserEmail);
    final name = await _storage.read(key: AppConstants.keyUserName);
    return {
      'token': token,
      'email': email,
      'name': name,
    };
  }
}
