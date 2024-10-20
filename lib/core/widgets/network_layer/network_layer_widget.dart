import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/res.dart';
import 'package:internet_connectivity_checker/internet_connectivity_checker.dart';
import 'package:vpn_detector/vpn_detector.dart';

class NetworkBuilderView extends StatefulWidget {
  final Widget child;

  const NetworkBuilderView({Key? key, required this.child}) : super(key: key);

  @override
  State<NetworkBuilderView> createState() => _NetworkBuilderViewState();
}

class _NetworkBuilderViewState extends State<NetworkBuilderView>
    with WidgetsBindingObserver {
  bool isVpnConnected = false;
  bool isDeviceRooted = false;
  bool isForceUpdate = false;
  bool huaweiDevice = false;

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<bool> isVpnConnection() async {
    return isVpnConnected = await VpnDetector().isVpnActive();
  }

  Future<bool> isRootedDevice() async {
    if (Platform.isIOS) {
      return isDeviceRooted = await FlutterJailbreakDetection.jailbroken;
    } else {
      return isDeviceRooted = await FlutterJailbreakDetection.developerMode;
    }
  }

  @override
  Widget build(BuildContext context) {
    isVpnConnection();
    isRootedDevice();
    return internetConnectivityBuilder(
      (ConnectivityStatus status) {
        if (status == ConnectivityStatus.offine) {
          return Scaffold(
            backgroundColor: context.colors.background,
            body: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.offline,
                    width: 250,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      "No Internet Connected",
                      style:
                          AppTextStyle.s20_w500(color: context.colors.primary),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 45,
                      width: 200,
                      decoration: BoxDecoration(
                          border: Border.all(color: context.colors.primary),
                          borderRadius: BorderRadius.circular(20)),
                      alignment: Alignment.center,
                      child: Text(
                        "Try Again",
                        style: AppTextStyle.s16_w500(
                            color: context.colors.primary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else if (isVpnConnected) {
          return Scaffold(
            backgroundColor: context.colors.background,
            body: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.offline,
                    width: 250,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      "VPN Connected",
                      style:
                          AppTextStyle.s20_w500(color: context.colors.primary),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 45,
                      width: 200,
                      decoration: BoxDecoration(
                          border: Border.all(color: context.colors.primary),
                          borderRadius: BorderRadius.circular(20)),
                      alignment: Alignment.center,
                      child: Text(
                        "Try Again",
                        style: AppTextStyle.s16_w500(
                            color: context.colors.primary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else if (isDeviceRooted) {
          return Scaffold(
            backgroundColor: context.colors.background,
            body: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.offline,
                    width: 250,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      "Device Rooted",
                      style:
                          AppTextStyle.s20_w500(color: context.colors.primary),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 45,
                      width: 200,
                      decoration: BoxDecoration(
                          border: Border.all(color: context.colors.primary),
                          borderRadius: BorderRadius.circular(20)),
                      alignment: Alignment.center,
                      child: Text(
                        "Try Again",
                        style: AppTextStyle.s16_w500(
                            color: context.colors.primary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return widget.child;
        }
      },
    );
  }
}
