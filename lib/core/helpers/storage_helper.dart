import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

class StorageHelper {
  StorageHelper._();

  static StorageHelper get instance => StorageHelper._();

  static const String _keyRole = 'user_role';
  static const String _keySellerStatus = 'seller_status';
  static const String _keyOnboardingComplete = 'onboarding_complete';

  Future<String?> getToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(ApplicationConstants.keyToken);
  }

  Future<void> saveToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(ApplicationConstants.keyToken, token);
  }

  Future<String?> getUserRole() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(_keyRole);
  }

  Future<void> saveUserRole(String role) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_keyRole, role);
  }

  Future<String?> getSellerStatus() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(_keySellerStatus);
  }

  Future<void> saveSellerStatus(String status) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_keySellerStatus, status);
  }

  Future<bool> getOnboardingComplete() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool(_keyOnboardingComplete) ?? false;
  }

  Future<void> saveOnboardingComplete() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_keyOnboardingComplete, true);
  }

  void clearSavedData()async{
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
  }

  String convertDigitsToLatin(String text) {
    var sb = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      switch (text[i]) {
      //Arabic digits
        case '\u0660':
          sb.write('0');
          break;
        case '\u0661':
          sb.write('1');
          break;
        case '\u0662':
          sb.write('2');
          break;
        case '\u0663':
          sb.write('3');
          break;
        case '\u0664':
          sb.write('4');
          break;
        case '\u0665':
          sb.write('5');
          break;
        case '\u0666':
          sb.write('6');
          break;
        case '\u0667':
          sb.write('7');
          break;
        case '\u0668':
          sb.write('8');
          break;
        case '\u0669':
          sb.write('9');
          break;
        default:
          sb.write(text[i]);
          break;
      }
    }
    return sb.toString();
  }

}