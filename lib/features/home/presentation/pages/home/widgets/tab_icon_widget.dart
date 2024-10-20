part of "home_widgets_imports.dart";

class TabIconWidget extends StatelessWidget {
  final int index;
  final bool active;
  final HomeController controller;

  const TabIconWidget({
    super.key,
    required this.index,
    required this.active,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    Color color = active ? context.colors.primary : Colors.grey;
    return Container(
      margin: const EdgeInsetsDirectional.only(top: 23),
      height: 45,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          active
              ? SvgPicture.asset(
                  controller.tabsData[index].activeImage,
                  height: 35.r,
                  width: 35.r,
                )
              : SvgPicture.asset(
                  controller.tabsData[index].unActiveImage,
                  height: 35.r,
                  width: 35.r,
                )
        ],
      ),
    );
  }
}
