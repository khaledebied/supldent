part of 'buyer_success_page_imports.dart';

class BuyerSuccessPageController {
  const BuyerSuccessPageController();

  void onContinue(BuildContext context) {
    context.router.replaceAll([const BuyerHomeRoute()]);
  }
}
