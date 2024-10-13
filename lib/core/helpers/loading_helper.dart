import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_tdd/core/constants/app_loader_widget.dart';
import 'package:injectable/injectable.dart';

@singleton
class LoadingHelper {


  final int _loadingTimeOutInSecond = 15;

  void showLoadingDialog({bool dismissOnTap = false}) {
    if (!EasyLoading.isShow) {
      EasyLoading().indicatorWidget = const LoadingDialogOverly();
      EasyLoading().contentPadding = EdgeInsets.zero;
      EasyLoading.show(
        maskType: EasyLoadingMaskType.clear,
        dismissOnTap: dismissOnTap,
      );
      Future.delayed(Duration(seconds: _loadingTimeOutInSecond), () {
        dismissDialog();
      });
    }
  }

  void dismissDialog() {
    EasyLoading.dismiss();
  }
}

class LoadingDialogOverly extends StatelessWidget {
  const LoadingDialogOverly({super.key});

  @override
  Widget build(BuildContext context) {
    const indicator = AppLoaderWidget.largeLogo();
    return SizedBox(
      height: 1,
      width: 1,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          /// This stack for preventing the black rectangle behind the loader indicator
          Positioned(
            width: indicator.size.value,
            height: indicator.size.value,
            child: Stack(
              children: [
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
                const Material(color: Colors.transparent, child: indicator),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
