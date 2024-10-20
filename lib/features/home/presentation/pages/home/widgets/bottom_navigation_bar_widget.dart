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
          itemCount: 4,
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
          elevation: 1,
          leftCornerRadius: 30,
          rightCornerRadius: 30,
          blurEffect: false,
          hideAnimationCurve: Curves.fastOutSlowIn,
          // hideAnimationController: ,
          backgroundColor: context.colors.white,
          splashColor: context.colors.primary,
          activeIndex: state.data,
          // gapLocation: GapLocation.none,
          splashSpeedInMilliseconds: 300,
          height: 80,
          onTap: (index) => controller.animateTabsPages(index, context),
        );
      },
    );
  }
}
