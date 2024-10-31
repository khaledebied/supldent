import 'dart:convert';

import 'package:flutter_tdd/core/helpers/encrypt_services.dart';

class ForgetPasswordEntity {
  final String? email;
  final String? phone;

  ForgetPasswordEntity({required this.email, required this.phone});

  Map<String, dynamic> toJson() => {
    if (email != null) 'email': email,
    if (phone != null) 'phone': phone,
  };
/// this method is used to convert the data to a map and then encrypt it
  Future<Map<String, String>> toEncodedMap() async {
    var encodedData = await EncryptServices.instance.encrypt(json.encode(toJson()));
    return {"data": encodedData};
  }
}