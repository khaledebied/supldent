part of 'home_imports.dart';

@RoutePage(name: "HomeRoute")
class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final HomeController controller = HomeController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        extendBody: true,
        backgroundColor: context.colors.white,
        body: BlocBuilder<GenericBloc<int>, GenericState<int>>(
          bloc: controller.homeTabCubit,
          builder: (context, state) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: controller.tabsData[state.data].page,
            );
          },
        ),
        bottomNavigationBar: BottomNavigationBarWidget(
          controller: controller,
        ),
      ),
    );
  }
}
