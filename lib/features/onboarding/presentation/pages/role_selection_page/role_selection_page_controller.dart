part of 'role_selection_page_imports.dart';

class RoleSelectionPageController {
  late final RoleSelectionCubit cubit;
  late final AnimationController buttonAnimController;
  late final Animation<double> buttonOpacity;
  late final Animation<Offset> buttonSlide;

  void init(TickerProvider vsync) {
    cubit = getIt<RoleSelectionCubit>();
    buttonAnimController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 300),
    );
    buttonOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: buttonAnimController, curve: Curves.easeOut),
    );
    buttonSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: buttonAnimController, curve: Curves.easeOut),
    );
  }

  void onRoleSelected(UserRole role) {
    final wasNull = cubit.state.data == null;
    cubit.selectRole(role);
    if (wasNull) buttonAnimController.forward();
  }

  void onContinue(BuildContext context, UserRole role) {
    context.router.push(LoginRoute(role: role));
  }

  void dispose() {
    buttonAnimController.dispose();
    cubit.close();
  }
}
