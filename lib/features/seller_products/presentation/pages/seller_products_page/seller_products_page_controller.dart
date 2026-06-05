part of 'seller_products_page_imports.dart';

class SellerProductsPageController {
  late final ProductListBloc listBloc;
  final filterCubit = ProductFilterCubit();

  void init() {
    listBloc = getIt<ProductListBloc>();
    listBloc.loadProducts();
  }

  void onSearch(String query) {
    listBloc.searchProducts(query);
  }

  void onFilterChanged(ProductStatusFilter filter) {
    filterCubit.onUpdateData(filter);
    listBloc.loadProducts(filter: filter, refresh: true);
  }

  Future<void> navigateToBulkImport(BuildContext context) async {
    final result = await context.router.push(const BulkImportRoute());
    if (result == true) {
      listBloc.loadProducts(
        filter: filterCubit.state.data,
        refresh: true,
      );
    }
  }

  Future<void> navigateToAddProduct(BuildContext context) async {
    final result = await context.router.push(AddEditProductRoute());
    if (result is SellerProductEntity) {
      listBloc.addProductLocally(result);
    }
  }

  Future<void> navigateToEditProduct(
      BuildContext context, SellerProductEntity product) async {
    final result =
        await context.router.push(AddEditProductRoute(product: product));
    if (result is SellerProductEntity) {
      listBloc.updateProductLocally(result);
    }
  }

  Future<void> deleteProduct(String id) async {
    await listBloc.deleteProduct(id);
  }

  void duplicateProduct(SellerProductEntity product) {
    final duplicate = SellerProductEntity(
      id: '',
      sellerId: product.sellerId,
      title: '${product.title} - نسخة',
      description: product.description,
      categoryId: product.categoryId,
      brand: product.brand,
      sku: null,
      price: product.price,
      originalPrice: product.originalPrice,
      stockQty: product.stockQty,
      lowStockThreshold: product.lowStockThreshold,
      images: List<String>.from(product.images),
      status: ProductStatus.draft,
      weight: product.weight,
      dimensions: product.dimensions,
      createdAt: DateTime.now(),
    );
    listBloc.addProductLocally(duplicate);
  }

  void togglePause(SellerProductEntity product) {
    final newStatus = product.status == ProductStatus.paused
        ? ProductStatus.published
        : ProductStatus.paused;
    listBloc.updateProductLocally(product.copyWith(status: newStatus));
  }

  void dispose() {
    listBloc.close();
    filterCubit.close();
  }
}
