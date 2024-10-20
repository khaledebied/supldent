part of 'home_widgets_imports.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final HomeController controller;

  const BottomNavigationBarWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<int>, GenericState<int>>(
      bloc: controller.homeTabCubit,
      builder: (context, state) {
        return AnimatedBottomNavigationBar.builder(
          itemCount: 3,
          shadow: BoxShadow(
            color: context.colors.greyWhite,
            blurRadius: 7,
            spreadRadius: 40,
            offset: const Offset(0, 0),
          ),
          tabBuilder: (int index, bool isActive) {
            return TabIconWidget(
              index: index,
              active: isActive,
              controller: controller,
            );
          },
          gapLocation: GapLocation.none,
          elevation: 0,
          blurEffect: false,
          hideAnimationCurve: Curves.fastOutSlowIn,
          backgroundColor: context.colors.white,
          splashColor: context.colors.primary,
          activeIndex: state.data,
          splashSpeedInMilliseconds: 300,
          height: 75,
          onTap: (index) => controller.animateTabsPages(index, context),
        );
      },
    );
  }
}
