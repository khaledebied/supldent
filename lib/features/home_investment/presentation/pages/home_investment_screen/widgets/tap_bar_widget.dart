part of'home_investment_screen_widgets_imports.dart';
class TapBarWidget extends StatelessWidget {
  final GenericBloc tabsBloc;
  const TapBarWidget({super.key, required this.tabsBloc});

  @override
  Widget build(BuildContext context) {
    var state = tabsBloc.state.data;
    return InkWell(
      onTap: () => tabsBloc.onUpdateData(state == 0 ? 1 : 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          TapBarItemWidget(
            index: 0,
            current: state,
            title: "تمويل",
          ),
          TapBarItemWidget(
            index: 1,
            current: state,
            title: "استثمار",
          )
        ],
      ),
    );
  }
}
