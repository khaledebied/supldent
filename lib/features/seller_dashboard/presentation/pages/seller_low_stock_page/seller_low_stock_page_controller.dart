part of 'seller_low_stock_page_imports.dart';

class SellerLowStockPageController {
  final filterCubit = GenericBloc<StockUrgencyFilter>(StockUrgencyFilter.all);

  static final List<ProductEntity> mockProducts = [
    const ProductEntity(
        id: 's1', name: 'مسكن ألم بنادول 500 مج', currentStock: 2, minStock: 20),
    const ProductEntity(
        id: 's2', name: 'شاش طبي معقم 10×10', currentStock: 1, minStock: 50),
    const ProductEntity(
        id: 's3', name: 'قفازات لاتكس مقاس M', currentStock: 5, minStock: 100),
    const ProductEntity(
        id: 's4', name: 'محقنة 5 مل معقمة', currentStock: 4, minStock: 200),
    const ProductEntity(
        id: 's5', name: 'كريم مرطب ديرما 50 مل', currentStock: 8, minStock: 30),
    const ProductEntity(
        id: 's6', name: 'شريط لاصق طبي', currentStock: 7, minStock: 40),
    const ProductEntity(
        id: 's7', name: 'مطهر جروح 100 مل', currentStock: 3, minStock: 25),
    const ProductEntity(
        id: 's8', name: 'قياس حرارة رقمي', currentStock: 2, minStock: 15),
    const ProductEntity(
        id: 's9', name: 'أقراص فيتامين C', currentStock: 10, minStock: 60),
    const ProductEntity(
        id: 's10', name: 'ضمادة جرح كبيرة', currentStock: 6, minStock: 80),
  ];

  List<ProductEntity> filteredProducts(StockUrgencyFilter filter) {
    switch (filter) {
      case StockUrgencyFilter.all:
        return mockProducts;
      case StockUrgencyFilter.critical:
        return mockProducts.where((p) => p.currentStock <= 2).toList();
      case StockUrgencyFilter.low:
        return mockProducts
            .where((p) => p.currentStock >= 3 && p.currentStock <= 5)
            .toList();
      case StockUrgencyFilter.warning:
        return mockProducts
            .where((p) => p.currentStock >= 6 && p.currentStock <= 10)
            .toList();
    }
  }

  void dispose() {
    filterCubit.close();
  }
}
