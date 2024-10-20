import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/presentation/pages/splash/splash_imports.dart';
import '../bloc/device_cubit/device_cubit.dart';
import 'di.dart';
import 'global_context.dart';

@lazySingleton
class Utilities {

  String convertDigitsToLatin(String s) {
    var sb = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      switch (s[i]) {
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
          sb.write(s[i]);
          break;
      }
    }
    return sb.toString();
  }
  // void changeLanguage(String lang, BuildContext context) async {
  //   context.read<DeviceCubit>().updateLanguage(Locale(lang));
  //   AutoRouter.of(getIt<GlobalContext>().context()).pushAndPopUntil(
  //      Splash(),
  //     predicate: (_) => false,
  //   );
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setString("lang", lang);
  // }
  // Future<void> onChangeLang(BuildContext context, String langCode) async {
  //   getIt<Utilities>().changeLanguage(langCode, context);
  //   await AutoRouter.of(getIt<GlobalContext>().context()).pushAndPopUntil(
  //     const Splash(),
  //     predicate: (_) => false,
  //   );
  // }
}
