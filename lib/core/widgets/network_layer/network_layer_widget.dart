import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';

import 'package:flutter_tdd/core/widgets/bottom_sheet_views/app_bottom_sheets.dart';
import 'package:flutter_tdd/res.dart';
import 'package:internet_connectivity_checker/internet_connectivity_checker.dart';
import 'package:vpn_detector/vpn_detector.dart';

import '../../helpers/di.dart';
import '../custom_exception_page.dart';

class NetworkBuilderView extends StatefulWidget {
  final Widget child;

  const NetworkBuilderView({super.key, required this.child});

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
       isDeviceRooted = await FlutterJailbreakDetection.jailbroken;
      context.read<DeviceCubit>().setDeviceRooted(isDeviceRooted);
      return isDeviceRooted;
    } else {
       isDeviceRooted = await FlutterJailbreakDetection.developerMode;
      context.read<DeviceCubit>().setDeviceRooted(isDeviceRooted);
      return isDeviceRooted;
    }


  }

  Future<bool> isAppNeedForceUpdate() async {
    return isForceUpdate = await getIt<Utilities>().isAppNeedForceUpdate();
  }

  @override
  Widget build(BuildContext context) {
    isRootedDevice();
    isVpnConnection();
    isAppNeedForceUpdate();
    var rooted =  context.watch<DeviceCubit>().state.model.isDeviceRooted;
    return internetConnectivityBuilder(
      (ConnectivityStatus status) {
        if (status == ConnectivityStatus.offine) {
          return CustomExceptionPage(
            image: Res.wifiDisconnected,
            message: Translate.s.internetError,
            headerMessage: Translate.s.internetErrorTitle,
            buttonText: Translate.s.tryAgain,
          );
        } else if (isVpnConnected) {
          return Scaffold(
            body: Stack(
              children: [
                widget.child,
                Container(
                  color: Colors.black38.withOpacity(0.5),
                ),
              ],
            ),
            bottomSheet: ScaffoldSheetWidget(
              errorTitle: Translate.s.vpnConnection,
            ),
          );
        } else if (isDeviceRooted||rooted) {
          return PopScope(
            canPop: false,
            child: Scaffold(
              body: Stack(
                children: [
                  widget.child,
                  Container(
                    color: Colors.black38.withOpacity(0.5),
                  ),
                ],
              ),
              bottomSheet: ScaffoldSheetWidget(
                errorTitle: Translate.s.rootDeviceError,
              ),
            ),
          );
        } else if (isForceUpdate) {
          return Scaffold(
            body: Stack(
              children: [
                widget.child,
                Container(
                  color: Colors.black38.withOpacity(0.5),
                ),
              ],
            ),
            bottomSheet: const ForceUpdateSheet(),
          );
        } else {
          return widget.child;
        }
      },
    );
  }
}
