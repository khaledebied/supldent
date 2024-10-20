part of 'home_imports.dart';

class HomeController {
  final GenericBloc<int> homeTabCubit = GenericBloc(0);

  List<HomeTabsModel> tabsData = [
      HomeTabsModel(
        page: Container(color: Colors.red),
        image: Res.menu,
        title: "",
      ),
      HomeTabsModel(
        page: Container(color: Colors.green),
        image: Res.dashboard,
        title: "",
      ),
      HomeTabsModel(
        page: Container(color: Colors.grey),
        image: Res.profile,
        title: "",
      ),
    ];


  void animateTabsPages(int index, BuildContext context) {
    if (index != homeTabCubit.state.data) {
      homeTabCubit.onUpdateData(index);
    }
  }
}
