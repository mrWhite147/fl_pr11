import 'package:encrypt/encrypt.dart' as encrypt;

class EncryptionService {
  static final _key = encrypt.Key.fromUtf8('my32charactertestkey123456789012');
  static final _iv = encrypt.IV.fromUtf8('1234567890123456');
  static final _encrypter = encrypt.Encrypter(encrypt.AES(_key));

  static String encryptText(String text) {
    if (text.isEmpty) return text;
    try {
      final encrypted = _encrypter.encrypt(text, iv: _iv);
      return encrypted.base64;
    } catch (e) {
      return text;
    }
  }
  
  static String decryptText(String encryptedBase64) {
    if (encryptedBase64.isEmpty) return "";
    try {
      return _encrypter.decrypt64(encryptedBase64, iv: _iv);
    } catch (e) {
      return encryptedBase64;
    }
  }
}