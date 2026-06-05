part of 'bulk_import_page_imports.dart';

@RoutePage()
class BulkImportPage extends StatefulWidget {
  const BulkImportPage({super.key});

  @override
  State<BulkImportPage> createState() => _BulkImportPageState();
}

class _BulkImportPageState extends State<BulkImportPage> {
  late final BulkImportPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = BulkImportPageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(title: 'استيراد منتجات'),
      body: BlocBuilder<GenericBloc<BulkImportState>, GenericState<BulkImportState>>(
        bloc: _controller.stateCubit,
        builder: (_, genState) {
          final bulkState = genState.data;
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStep(
                  colors,
                  step: '1',
                  title: 'تحميل النموذج',
                  child: _buildDownloadTemplate(colors, bulkState),
                ),
                SizedBox(height: 20.h),
                _buildStep(
                  colors,
                  step: '2',
                  title: 'رفع الملف',
                  child: _buildUploadArea(colors, bulkState),
                ),
                if (bulkState.result != null) ...[
                  SizedBox(height: 20.h),
                  _buildValidationResult(colors, bulkState.result!),
                ],
                SizedBox(height: 32.h),
                _buildImportButton(colors, bulkState),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStep(AppColors colors, {
    required String step,
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28.r,
              height: 28.r,
              decoration: BoxDecoration(
                color: colors.sellerOrange,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(step,
                  style: AppTextStyle.s14_w700(color: colors.white)),
            ),
            SizedBox(width: 10.w),
            Text(title, style: AppTextStyle.s16_w700(color: colors.textColor)),
          ],
        ),
        SizedBox(height: 12.h),
        child,
      ],
    );
  }

  Widget _buildDownloadTemplate(AppColors colors, BulkImportState state) {
    return Row(
      children: [
        Expanded(
          child: AsyncButton(
            text: 'تحميل النموذج (CSV)',
            bgColor: colors.sellerOrange.withValues(alpha: 0.1),
            txtColor: colors.sellerOrange,
            onPressed: _controller.downloadTemplate,
          ),
        ),
        SizedBox(width: 10.w),
        Icon(Icons.download_outlined, color: colors.sellerOrange, size: 20.r),
      ],
    );
  }

  Widget _buildUploadArea(AppColors colors, BulkImportState state) {
    return GestureDetector(
      onTap: () => _controller.pickFile(context),
      child: Container(
        width: double.infinity,
        height: 120.h,
        decoration: BoxDecoration(
          border: Border.all(
            color: state.fileName != null
                ? colors.snackBarGreenSuccess
                : colors.sellerOrange,
            width: 1.5,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(12.r),
          color: state.fileName != null
              ? colors.snackBarGreenSuccess.withValues(alpha: 0.05)
              : colors.sellerOrange.withValues(alpha: 0.03),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              state.fileName != null
                  ? Icons.check_circle_outline
                  : Icons.upload_file,
              color: state.fileName != null
                  ? colors.snackBarGreenSuccess
                  : colors.sellerOrange,
              size: 32.r,
            ),
            SizedBox(height: 8.h),
            Text(
              state.fileName ?? 'اضغط لاختيار ملف (.xlsx, .csv)',
              style: AppTextStyle.s13_w400(
                color: state.fileName != null
                    ? colors.snackBarGreenSuccess
                    : colors.subTextGreyColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildValidationResult(AppColors colors, BulkImportResultEntity result) {
    return Column(
      children: [
        if (result.successCount > 0)
          Container(
            padding: EdgeInsets.all(12.r),
            margin: EdgeInsets.only(bottom: 8.h),
            decoration: BoxDecoration(
              color: colors.snackBarGreenSuccess.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                  color: colors.snackBarGreenSuccess.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle,
                    color: colors.snackBarGreenSuccess, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  'تم التحقق من ${result.successCount} منتج بنجاح',
                  style: AppTextStyle.s13_w500(
                      color: colors.snackBarGreenSuccess),
                ),
              ],
            ),
          ),
        if (result.errorCount > 0)
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: colors.dangerColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                  color: colors.dangerColor.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.error_outline,
                    color: colors.dangerColor, size: 20.r),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    '${result.errorCount} أخطاء - يرجى مراجعة الملف',
                    style:
                        AppTextStyle.s13_w500(color: colors.dangerColor),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildImportButton(AppColors colors, BulkImportState state) {
    final canImport = state.fileName != null &&
        (state.result == null || state.result!.errorCount == 0);

    return Column(
      children: [
        AsyncButton(
          text: 'استيراد الآن',
          bgColor: colors.sellerOrange,
          txtColor: colors.white,
          enabled: canImport,
          height: 52,
          onPressed: () => _controller.importNow(context),
        ),
      ],
    );
  }
}
