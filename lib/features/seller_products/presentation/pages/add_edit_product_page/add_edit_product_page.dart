part of 'add_edit_product_page_imports.dart';

@RoutePage()
class AddEditProductPage extends StatefulWidget {
  final SellerProductEntity? product;

  const AddEditProductPage({super.key, this.product});

  @override
  State<AddEditProductPage> createState() => _AddEditProductPageState();
}

class _AddEditProductPageState extends State<AddEditProductPage> {
  late final AddEditProductPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AddEditProductPageController(widget.product)..init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isEdit = widget.product != null;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _controller.confirmDiscard(context);
        if (shouldPop && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          backgroundColor: colors.white,
          elevation: 0,
          title: Text(
            isEdit ? 'تعديل المنتج' : 'منتج جديد',
            style: AppTextStyle.s18_w700(color: colors.textColor),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.close, color: colors.textColor),
            onPressed: () async {
              final shouldPop = await _controller.confirmDiscard(context);
              if (shouldPop && context.mounted) Navigator.of(context).pop();
            },
          ),
          actions: [
            AsyncButton(
              text: 'نشر',
              bgColor: Colors.transparent,
              txtColor: colors.tealColor,
              height: 36,
              width: 72,
              textSize: 14,
              onPressed: () => _controller.onPublish(context),
            ),
          ],
        ),
        body: BlocBuilder<AddEditProductCubit, AddEditProductState>(
          bloc: _controller.cubit,
          builder: (_, state) => SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 100.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                _buildSectionHeader(colors, 'الصور'),
                SizedBox(height: 8.h),
                ImagePickerGridWidget(
                  cubit: _controller.cubit,
                  onPickImages: () => _controller.pickImages(context),
                ),
                SizedBox(height: 16.h),
                _buildSectionHeader(colors, 'المعلومات الأساسية'),
                SizedBox(height: 8.h),
                _buildBasicInfoSection(colors, state),
                SizedBox(height: 16.h),
                _buildSectionHeader(colors, 'السعر والمخزون'),
                SizedBox(height: 8.h),
                _buildPriceStockSection(colors, state),
                SizedBox(height: 16.h),
                _buildSectionHeader(colors, 'الشحن'),
                SizedBox(height: 8.h),
                _buildShippingSection(colors, state),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomActions(colors),
      ),
    );
  }

  Widget _buildSectionHeader(AppColors colors, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        title,
        style: AppTextStyle.s16_w700(color: colors.textColor),
      ),
    );
  }

  Widget _buildBasicInfoSection(AppColors colors, AddEditProductState state) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          GenericTextField(
            controller: _controller.titleController,
            label: 'اسم المنتج*',
            hint: 'أدخل اسم المنتج',
            fieldTypes: FieldTypes.normal,
            type: TextInputType.text,
            action: TextInputAction.next,
            maxLength: 100,
            validate: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
            onChange: _controller.cubit.updateTitle,
          ),
          SizedBox(height: 12.h),
          GestureDetector(
            onTap: () => _controller.openCategoryPicker(context),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              decoration: BoxDecoration(
                border: Border.all(color: colors.disableGray),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      state.categoryName ?? 'اختر الفئة*',
                      style: state.categoryName != null
                          ? AppTextStyle.s14_w400(color: colors.textColor)
                          : AppTextStyle.s14_w400(color: colors.subTextGreyColor),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios,
                      size: 14.r, color: colors.subTextGreyColor),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h),
          GenericTextField(
            controller: _controller.brandController,
            label: 'الماركة',
            hint: 'اختياري',
            fieldTypes: FieldTypes.normal,
            type: TextInputType.text,
            action: TextInputAction.next,
            validate: (_) => null,
            onChange: _controller.cubit.updateBrand,
          ),
          SizedBox(height: 12.h),
          GenericTextField(
            controller: _controller.descriptionController,
            label: 'الوصف',
            hint: 'وصف المنتج...',
            fieldTypes: FieldTypes.normal,
            type: TextInputType.multiline,
            action: TextInputAction.newline,
            max: 4,
            maxLength: 500,
            validate: (_) => null,
            onChange: _controller.cubit.updateDescription,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceStockSection(AppColors colors, AddEditProductState state) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: GenericTextField(
                  controller: _controller.priceController,
                  label: 'السعر*',
                  hint: '0.00',
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.numberWithOptions(decimal: true),
                  action: TextInputAction.next,
                  suffixWidget: Text('ج.م',
                      style: AppTextStyle.s12_w400(
                          color: colors.subTextGreyColor)),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))
                  ],
                  validate: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
                  onChange: _controller.cubit.updatePrice,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: GenericTextField(
                  controller: _controller.originalPriceController,
                  label: 'سعر قبل الخصم',
                  hint: '0.00',
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.numberWithOptions(decimal: true),
                  action: TextInputAction.next,
                  suffixWidget: Text('ج.م',
                      style: AppTextStyle.s12_w400(
                          color: colors.subTextGreyColor)),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))
                  ],
                  validate: (_) => null,
                  onChange: _controller.cubit.updateOriginalPrice,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: GenericTextField(
                  controller: _controller.stockQtyController,
                  label: 'الكمية المتاحة*',
                  hint: '0',
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.number,
                  action: TextInputAction.next,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validate: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
                  onChange: _controller.cubit.updateStockQty,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: GenericTextField(
                  controller: _controller.skuController,
                  label: 'SKU',
                  hint: 'اختياري',
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.text,
                  action: TextInputAction.next,
                  validate: (_) => null,
                  onChange: _controller.cubit.updateSku,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          GenericTextField(
            controller: _controller.lowStockController,
            label: 'حد التنبيه',
            hint: '10',
            fieldTypes: FieldTypes.normal,
            type: TextInputType.number,
            action: TextInputAction.next,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validate: (_) => null,
            onChange: _controller.cubit.updateLowStockThreshold,
          ),
        ],
      ),
    );
  }

  Widget _buildShippingSection(AppColors colors, AddEditProductState state) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          GenericTextField(
            controller: _controller.weightController,
            label: 'الوزن بالكيلو',
            hint: '0.00',
            fieldTypes: FieldTypes.normal,
            type: TextInputType.numberWithOptions(decimal: true),
            action: TextInputAction.next,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))
            ],
            validate: (_) => null,
            onChange: _controller.cubit.updateWeight,
          ),
          SizedBox(height: 12.h),
          GenericTextField(
            controller: _controller.dimensionsController,
            label: 'الأبعاد (W×H×D cm)',
            hint: 'مثال: 10×20×5',
            fieldTypes: FieldTypes.normal,
            type: TextInputType.text,
            action: TextInputAction.done,
            validate: (_) => null,
            onChange: _controller.cubit.updateDimensions,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(AppColors colors) {
    return BlocBuilder<AddEditProductCubit, AddEditProductState>(
      bloc: _controller.cubit,
      builder: (_, state) => Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w,
            12.h + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(
          color: colors.white,
          boxShadow: [
            BoxShadow(
              color: colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AsyncButton(
              text: 'نشر المنتج',
              bgColor: colors.sellerOrange,
              txtColor: colors.white,
              enabled: state.canPublish,
              onPressed: () => _controller.onPublish(context),
            ),
            SizedBox(height: 10.h),
            AsyncButton(
              text: 'حفظ كمسودة',
              bgColor: colors.greyWhite,
              txtColor: colors.sellerOrange,
              onPressed: () => _controller.onSaveDraft(context),
            ),
          ],
        ),
      ),
    );
  }
}
