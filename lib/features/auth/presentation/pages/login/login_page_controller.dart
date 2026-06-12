part of 'login_page_imports.dart';

class LoginPageController {
  late final LoginCubit cubit;

  void init() {
    cubit = getIt<LoginCubit>();
  }

  void onLoginSuccess(BuildContext context, UserRole role) {
    context.router.push(CompleteProfileRoute(role: role));
  }

  void continueAsGuest(BuildContext context) {
    context.router.replaceAll([const BuyerHomeRoute()]);
  }

  void dispose() {
    cubit.close();
  }
}
