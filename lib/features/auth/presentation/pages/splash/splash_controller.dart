part of 'splash_imports.dart';

class SplashController {
  late gif.GifController controller;
bool isRootedDevice = false;
  void manipulateSaveData(
      BuildContext context, TickerProviderStateMixin ticker) async {
    _initSplashLoading(ticker);
    if (isRootedDevice==false) {
      await Future.delayed(const Duration(seconds: 3));
    } else {
      AppBottomSheets.showErrorBottomSheet(
          context: context, errorTitle: Translate.s.rootDeviceError);
    }
  }

  void _initSplashLoading(TickerProviderStateMixin ticker) {
    controller = gif.GifController(vsync: ticker);
    controller.repeat(
        min: 0,
        max: controller.upperBound,
        period: const Duration(milliseconds: 500));
  }

  void dispose() {
    controller.dispose();
  }


}
