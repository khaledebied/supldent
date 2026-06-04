part of 'splash_page_imports.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late final SplashPageController _controller;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
    ));
    _controller = SplashPageController()..init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return BlocProvider.value(
      value: _controller.cubit,
      child: BlocListener<SplashCubit, SplashStatus>(
        listener: _controller.onStatusChanged,
        child: Scaffold(
          backgroundColor: colors.white,
          body: const Center(child: SplashLogoWidget()),
        ),
      ),
    );
  }
}
