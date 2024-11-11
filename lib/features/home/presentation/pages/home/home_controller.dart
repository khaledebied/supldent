part of 'home_imports.dart';

class HomeController {
  final GenericBloc<int> homeTabCubit = GenericBloc(0);

  List<HomeTabsModel> tabsData = [
    HomeTabsModel(
      page: Container(color: Colors.grey),
      activeImage: Res.activeDashboard,
      unActiveImage: Res.unActiveDashboard,
    ),
    HomeTabsModel(
      page: CustomTapBarPages(
        tabsBloc: GenericBloc(0),
        firstTab: const HomeLoanScreen(),
        secondTab: const HomeInvestmentScreen(),
      ),
      activeImage: Res.activeMenu,
      unActiveImage: Res.unActiveMenu,
    ),
    HomeTabsModel(
      page: const Profile(),
      activeImage: Res.activeProfile,
      unActiveImage: Res.unActiveProfile,
    ),
  ];

  void animateTabsPages(int index, BuildContext context) {
    if (index != homeTabCubit.state.data) {
      homeTabCubit.onUpdateData(index);
    }
  }
}
