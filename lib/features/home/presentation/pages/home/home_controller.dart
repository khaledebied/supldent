part of 'home_imports.dart';

class HomeController {
  final GenericBloc<int> homeTabCubit = GenericBloc(0);

  List<HomeTabsModel> tabsData = [
    HomeTabsModel(
      page: Container(color: Colors.grey),
      activeImage: Res.activeProfile,
      unActiveImage: Res.unActiveProfile,
    ),
    HomeTabsModel(
      page: Container(color: Colors.red),
      activeImage: Res.activeMenu,
      unActiveImage: Res.unActiveMenu,
    ),
    HomeTabsModel(
      page: Container(color: Colors.green),
      activeImage: Res.activeDashboard,
      unActiveImage: Res.unActiveDashboard,
    ),
  ];

  void animateTabsPages(int index, BuildContext context) {
    if (index != homeTabCubit.state.data) {
      homeTabCubit.onUpdateData(index);
    }
  }
}
