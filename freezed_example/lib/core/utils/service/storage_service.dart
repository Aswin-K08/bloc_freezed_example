import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class StorageService {
  Future<SharedPreferences> get _storage => SharedPreferences.getInstance();

  Future<bool> isLoggedIn() async {
    final storage = await _storage;
    return storage.getBool('isLoggedIn') ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final storage = await _storage;
    await storage.setBool('isLoggedIn', value);
  }

  Future<void> setToken(String token) async {
    final storage = await _storage;
    await storage.setString('token', token);
  }

  Future<String?> getToken() async {
    final storage = await _storage;
    return storage.getString('token');
  }

  Future<void> clear() async {
    final storage = await _storage;
    await storage.clear();
  }
}
