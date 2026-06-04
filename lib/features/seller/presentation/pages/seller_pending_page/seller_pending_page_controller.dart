part of 'seller_pending_page_imports.dart';

class SellerPendingPageController {
  const SellerPendingPageController();

  Future<void> onContinue(BuildContext context) async {
    await StorageHelper.instance.saveSellerStatus('pending');
    if (context.mounted) {
      context.router.replaceAll([const SellerDashboardRoute()]);
    }
  }
}
