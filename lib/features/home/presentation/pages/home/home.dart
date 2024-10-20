part of 'home_imports.dart';

@RoutePage(name: "HomeRoute")
class Home extends StatefulWidget {
  final int index;

  const Home({Key? key, required this.index}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final HomeController controller = HomeController();

  @override
  void initState() {
    controller.homeTabCubit.onUpdateData(widget.index);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: DefaultTabController(
        length: 3,
        initialIndex: widget.index,
        child: Scaffold(
          extendBody: true,
          backgroundColor: context.colors.white,
          body: BlocBuilder<GenericBloc<int>, GenericState<int>>(
            bloc: controller.homeTabCubit,
            builder: (context, state) {
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: controller.tabsData[state.data].page,
              );
            },
          ),
          bottomNavigationBar: BottomNavigationBarWidget(controller: controller),
        ),
      ),
    );
  }
}
