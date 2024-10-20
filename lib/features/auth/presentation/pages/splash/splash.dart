part of 'splash_imports.dart';

@RoutePage()
class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
  final SplashController splashController = SplashController();

  @override
  void dispose() {
    splashController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    splashController.manipulateSaveData(context, this);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    precacheImage(const AssetImage(Res.splashLoadingLogo), context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlurredBackground(
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(100),
          child: gif.Gif(
            image: const AssetImage(Res.splashLoadingLogo),
            controller: splashController.controller,
            autostart: gif.Autostart.loop,
            placeholder: (context) => const SizedBox(),
            onFetchCompleted: () {
              splashController.controller.reset();
              splashController.controller.forward();
            },
          ),
        ),
      ),
    );
  }
}
