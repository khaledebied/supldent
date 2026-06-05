part of 'seller_products_page_widgets_imports.dart';

class ProductListItemWidget extends StatelessWidget {
  const ProductListItemWidget({
    super.key,
    required this.product,
    required this.onEdit,
    required this.onDelete,
    required this.onDuplicate,
    required this.onTogglePause,
  });

  final SellerProductEntity product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onDuplicate;
  final VoidCallback onTogglePause;

  @override
  Widget build(BuildContext context) {
    return AppProductCard(
      product: product,
      onEdit: onEdit,
      onDelete: onDelete,
      onDuplicate: onDuplicate,
      onTogglePause: onTogglePause,
    );
  }
}
