part of 'add_edit_product_page_widgets_imports.dart';

class ImagePickerGridWidget extends StatelessWidget {
  const ImagePickerGridWidget({
    super.key,
    required this.cubit,
    required this.onPickImages,
  });

  final AddEditProductCubit cubit;
  final VoidCallback onPickImages;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocBuilder<AddEditProductCubit, AddEditProductState>(
      bloc: cubit,
      builder: (_, state) {
        final uploaded = state.uploadedImageUrls;
        final pending = state.pendingImageFiles;
        final totalCount = uploaded.length + pending.length;
        final canAddMore = totalCount < 8;

        return SizedBox(
          height: 90.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              if (canAddMore) _buildAddSlot(colors),
              ...List.generate(uploaded.length, (i) => _buildUploadedImage(
                  colors, uploaded[i], i)),
              ...List.generate(pending.length, (i) => _buildPendingImage(
                  colors, pending[i], i)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAddSlot(AppColors colors) {
    return GestureDetector(
      onTap: onPickImages,
      child: Container(
        width: 80.w,
        height: 80.h,
        margin: EdgeInsets.only(left: 8.w),
        decoration: BoxDecoration(
          border: Border.all(
            color: colors.sellerOrange,
            width: 1.5,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(10.r),
          color: colors.sellerOrange.withValues(alpha: 0.05),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo_outlined,
                color: colors.sellerOrange, size: 24.r),
            SizedBox(height: 4.h),
            Text(
              'أضف صورة',
              style: AppTextStyle.s9_w400(color: colors.sellerOrange),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadedImage(AppColors colors, String url, int index) {
    return Stack(
      children: [
        Container(
          width: 80.w,
          height: 80.h,
          margin: EdgeInsets.only(left: 8.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            color: colors.greyWhite,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.network(url, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(Icons.broken_image,
                    color: colors.disableGray)),
          ),
        ),
        Positioned(
          top: 2,
          left: 2,
          child: GestureDetector(
            onTap: () => cubit.removeUploadedImage(index),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: colors.dangerColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, color: colors.white, size: 12.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPendingImage(AppColors colors, File file, int index) {
    return Stack(
      children: [
        Container(
          width: 80.w,
          height: 80.h,
          margin: EdgeInsets.only(left: 8.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            color: colors.greyWhite,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.file(file, fit: BoxFit.cover),
          ),
        ),
        Positioned(
          top: 2,
          left: 2,
          child: GestureDetector(
            onTap: () => cubit.removePendingImage(index),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: colors.dangerColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, color: colors.white, size: 12.r),
            ),
          ),
        ),
        Positioned(
          bottom: 2,
          right: 2,
          child: Container(
            padding: EdgeInsets.all(3.r),
            decoration: BoxDecoration(
              color: colors.sellerOrange.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Text(
              'جديد',
              style: AppTextStyle.s8_w400(color: colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
