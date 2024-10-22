part of 'splash_imports.dart';

class SplashController {
  late gif.GifController controller;

  void manipulateSaveData(
      BuildContext context, TickerProviderStateMixin ticker) async {
    _initSplashLoading(ticker);
    await Future.delayed(const Duration(seconds: 4));
    AutoRouter.of(context).push(HomeRoute(index: 1));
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
