import 'dart:convert';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart';
import 'storage_utilities.dart';

class CryptoHelper {
  static const String _keyName = 'aes_encryption_key';
  
  /// AES-GCM requires a 32-byte key for AES-256
  static Future<Key> _getOrCreateKey() async {
    String? storedKey = await StorageUtilities.getString(_keyName);
    if (storedKey == null) {
      final newKey = Key.fromSecureRandom(32);
      await StorageUtilities.setString(_keyName, newKey.base64);
      return newKey;
    }
    return Key.fromBase64(storedKey);
  }

  /// Encrypts text using AES-GCM
  static Future<String> encrypt(String text) async {
    final key = await _getOrCreateKey();
    final iv = IV.fromSecureRandom(12); // GCM standard IV size is 12 bytes
    final encrypter = Encrypter(AES(key, mode: AESMode.gcm));

    final encrypted = encrypter.encrypt(text, iv: iv);
    
    // Combine IV and Ciphertext for storage (IV:12 bytes + Ciphertext)
    final combined = Uint8List.fromList(iv.bytes + encrypted.bytes);
    return base64.encode(combined);
  }

  /// Decrypts text using AES-GCM
  static Future<String> decrypt(String base64Data) async {
    try {
      final key = await _getOrCreateKey();
      final data = base64.decode(base64Data);
      
      // Extract IV (first 12 bytes) and Ciphertext
      final iv = IV(data.sublist(0, 12));
      final ciphertext = data.sublist(12);
      
      final encrypter = Encrypter(AES(key, mode: AESMode.gcm));
      return encrypter.decrypt(Encrypted(ciphertext), iv: iv);
    } catch (e) {
      // If decryption fails, it might be old CBC data or tampered with
      throw Exception('Decryption failed: possible tampering or legacy format');
    }
  }
}
