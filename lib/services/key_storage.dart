import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class KeyStorage {
  static const _storage = FlutterSecureStorage();
  static const _geminiKeysKey = 'gemini_keys';
  static const _pcIpKey = 'pc_ip';
  static const _pcUsernameKey = 'pc_username';
  static const _pcPasswordKey = 'pc_password';

  static Future<void> saveGeminiKeys(List<String> keys) async {
    await _storage.write(key: _geminiKeysKey, value: keys.join(','));
  }

  static Future<List<String>> getGeminiKeys() async {
    final keys = await _storage.read(key: _geminiKeysKey);
    if (keys == null || keys.isEmpty) return [];
    return keys.split(',');
  }

  static Future<void> savePcConfig(String ip, String username, String password) async {
    await _storage.write(key: _pcIpKey, value: ip);
    await _storage.write(key: _pcUsernameKey, value: username);
    await _storage.write(key: _pcPasswordKey, value: password);
  }

  static Future<Map<String, String?>> getPcConfig() async {
    return {
      'ip': await _storage.read(key: _pcIpKey),
      'username': await _storage.read(key: _pcUsernameKey),
      'password': await _storage.read(key: _pcPasswordKey),
    };
  }
}
