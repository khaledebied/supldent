part of 'home_investment_screen_imports.dart';

@RoutePage(name: "HomeInvestmentScreenRoute")
class HomeInvestmentScreen extends StatefulWidget {
  const HomeInvestmentScreen({super.key});

  @override
  State<HomeInvestmentScreen> createState() => _HomeInvestmentScreenState();
}

class _HomeInvestmentScreenState extends State<HomeInvestmentScreen> {
  final HomeInvestmentScreenController controller = HomeInvestmentScreenController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: BlocBuilder<GenericBloc<int>, GenericState<int>>(
        bloc: controller.tabsBloc,
        builder: (context, state) {
          return Column(
            children: [
              Gaps.vGap50,
              const HomeAppBarWidget(),
              Gaps.vGap5,
              TapBarWidget(tabsBloc: controller.tabsBloc),
              Expanded(
                child: state.data == 0 ?  Container(color: Colors.yellow,):Container(color: Colors.green,),
              )
            ],
          );
        },
      ),
    );
  }
}
