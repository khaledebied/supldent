part of 'seller_products_page_widgets_imports.dart';

class ProductFilterChipWidget extends StatelessWidget {
  const ProductFilterChipWidget({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final ProductStatusFilter selectedFilter;
  final ValueChanged<ProductStatusFilter> onFilterChanged;

  static const List<(ProductStatusFilter, String)> _filters = [
    (ProductStatusFilter.all, 'الكل'),
    (ProductStatusFilter.published, 'منشور'),
    (ProductStatusFilter.draft, 'مسودة'),
    (ProductStatusFilter.outOfStock, 'نفذت الكمية'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AppFilterChipList<ProductStatusFilter>(
      items: _filters,
      selected: selectedFilter,
      onSelected: onFilterChanged,
      activeColor: colors.sellerOrange,
    );
  }
}
