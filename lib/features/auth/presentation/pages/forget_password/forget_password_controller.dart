part of 'forget_password_imports.dart';

class ForgetPasswordController {
  GlobalKey<FormState> formKey = GlobalKey();
  GlobalKey<CustomButtonState> btnKey = GlobalKey();
  PageController pageController = PageController();
  GenericBloc<int> currentPageCubit = GenericBloc(0);
String? phone ;



  void nextPage() {
    pageController.nextPage(
        duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
  }

  void previousPage(BuildContext context) {
    if(pageController.page!.toInt() == 0) {
      AutoRouter.of(context).pop();
    }else{
      pageController.previousPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
    }

  }
}
