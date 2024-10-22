import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/extensions/int.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../env/app_env_type.dart';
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

  Future<void> changeLanguage(String lang, BuildContext context) async {
    context.read<DeviceCubit>().updateLanguage(Locale(lang));
    AutoRouter.of(context).push(const Splash());
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("lang", lang);
  }

  Future<bool> isAppNeedForceUpdate() async {
    final remoteConfigKey = AppEnvType.prod.value == "prod"
        ? "minimum_version"
        : "minimum_version_test";
    //Get Current installed version of app
    final PackageInfo info = await PackageInfo.fromPlatform();
    double currentVersion =
        double.parse(info.version.trim().replaceAll(".", ""));
    //Get Latest version info from firebase config
    final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
    try {
      remoteConfig.setConfigSettings(RemoteConfigSettings(
          fetchTimeout: 1.days, minimumFetchInterval: 1.days));
      await remoteConfig.ensureInitialized();

      // Using default duration to force fetching from remote server.
      double newVersion = 00;
      remoteConfig.getString(remoteConfigKey);

      await remoteConfig.fetchAndActivate().whenComplete(
        () {
          newVersion = double.parse(remoteConfig
              .getString(remoteConfigKey)
              .trim()
              .replaceAll(".", ""));
        },
      );
      debugPrint("===============$newVersion=======$currentVersion");
      remoteConfig.onConfigUpdated.listen((event) async {
        await remoteConfig.activate();
      });
      if (newVersion > currentVersion) {
        return true;
      }
    } catch (exception) {
      print("Exception On Force App Update: $exception");
      // Sentry.captureException(exception);
      return false;
    }
    return false;
  }

   Future<void> redirectToStore() async {
    const String appStoreUrl = 'https://apps.apple.com/app/id6451109474';
    const String playStoreUrl =
        'https://play.google.com/store/apps/details?id=sa.moneymoon.app';

    if (Platform.isIOS) {
      if (await canLaunch(appStoreUrl)) {
        await launch(appStoreUrl);
      } else {
        throw 'Could not launch $appStoreUrl';
      }
    } else if (Platform.isAndroid) {
      if (await canLaunch(playStoreUrl)) {
        await launch(playStoreUrl);
      } else {
        throw 'Could not launch $playStoreUrl';
      }
    }
  }
}
