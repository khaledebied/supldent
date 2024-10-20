import 'dart:convert';

import 'package:aescryptojs/aescryptojs.dart';

class EncryptServices {
  EncryptServices._();

  static final EncryptServices instance = EncryptServices._();

  final String _key = "abcdefghijklmnopqrstuvwxyzyxwvutsrqponmlkjihgfedcba";

  Future<String> encrypt(String data) async {
    return encryptAESCryptoJS(data, _key);
  }

  Future<Map<String, dynamic>> decrypt(String data) async {
    final aes = decryptAESCryptoJS(data, _key);
    return json.decode(aes);
  }

  Future<dynamic> customDecrypt(String data) async {
    final aes = decryptAESCryptoJS(data, _key);
    return json.decode(aes);
  }
}
