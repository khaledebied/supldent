part of 'add_edit_product_page_imports.dart';

class AddEditProductPageController {
  final SellerProductEntity? editProduct;

  late final AddEditProductCubit cubit;
  late final GetCategoriesUseCase _getCategoriesUseCase;
  List<CategoryEntity> _categories = [];

  final titleController = TextEditingController();
  final brandController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final originalPriceController = TextEditingController();
  final stockQtyController = TextEditingController();
  final skuController = TextEditingController();
  final lowStockController = TextEditingController(text: '10');
  final weightController = TextEditingController();
  final dimensionsController = TextEditingController();

  AddEditProductPageController(this.editProduct);

  void init() {
    cubit = getIt<AddEditProductCubit>();
    _getCategoriesUseCase = getIt<GetCategoriesUseCase>();
    _loadCategories();

    if (editProduct != null) {
      cubit.prefillFromEntity(editProduct!);
      titleController.text = editProduct!.title;
      brandController.text = editProduct!.brand ?? '';
      descriptionController.text = editProduct!.description ?? '';
      priceController.text = editProduct!.price.toString();
      originalPriceController.text =
          editProduct!.originalPrice?.toString() ?? '';
      stockQtyController.text = editProduct!.stockQty.toString();
      skuController.text = editProduct!.sku ?? '';
      lowStockController.text = editProduct!.lowStockThreshold.toString();
      weightController.text = editProduct!.weight?.toString() ?? '';
      dimensionsController.text = editProduct!.dimensions ?? '';
    }
  }

  Future<void> _loadCategories() async {
    final result = await _getCategoriesUseCase();
    result.when(
      isSuccess: (cats) => _categories = cats ?? [],
      isError: (_) {},
    );
  }

  Future<void> pickImages(BuildContext context) async {
    final fileService = getIt<AppFileService>();
    final files = await fileService.pickImagesFiles(context, allowMulti: true);
    if (files != null) {
      for (final file in files) {
        cubit.addPendingImage(file);
      }
    }
  }

  Future<void> openCategoryPicker(BuildContext context) async {
    if (_categories.isEmpty) await _loadCategories();
    if (!context.mounted) return;
    await CategoryPickerBottomSheet.show(
      context,
      categories: _categories,
      onSelected: cubit.updateCategory,
    );
  }

  Future<void> onPublish(BuildContext context) async {
    final entity =
        await cubit.publishProduct(editId: editProduct?.id.isNotEmpty == true ? editProduct!.id : null);
    if (entity != null && context.mounted) {
      Navigator.of(context).pop(entity);
    }
  }

  Future<void> onSaveDraft(BuildContext context) async {
    final entity = await cubit.saveDraft(
        editId: editProduct?.id.isNotEmpty == true ? editProduct!.id : null);
    if (entity != null && context.mounted) {
      Navigator.of(context).pop(entity);
    }
  }

  Future<bool> confirmDiscard(BuildContext context) async {
    final state = cubit.state;
    final hasChanges = state.title.isNotEmpty ||
        state.priceText.isNotEmpty ||
        state.pendingImageFiles.isNotEmpty;

    if (!hasChanges) return true;

    final colors = AppColors.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.white,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppTextStyle.s16_w700(color: colors.textColor),
        contentTextStyle: AppTextStyle.s14_w400(color: colors.subTextGreyColor),
        title: const Text('تجاهل التغييرات؟'),
        content: const Text('ستفقد جميع التغييرات غير المحفوظة.'),
        actions: [
          AppTextButton.minCustom(
            text: 'إلغاء',
            bgColor: Colors.transparent,
            txtColor: colors.subTextGreyColor,
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          AppTextButton.minCustom(
            text: 'تجاهل',
            bgColor: Colors.transparent,
            txtColor: colors.dangerColor,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void dispose() {
    cubit.close();
    titleController.dispose();
    brandController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    originalPriceController.dispose();
    stockQtyController.dispose();
    skuController.dispose();
    lowStockController.dispose();
    weightController.dispose();
    dimensionsController.dispose();
  }
}
