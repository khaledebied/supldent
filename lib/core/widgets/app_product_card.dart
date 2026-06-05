import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/stock_badge_widget.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';

/// Reusable seller product list card with swipe-to-delete/pause,
/// 3-dot menu, and confirm-delete dialog.
class AppProductCard extends StatelessWidget {
  final SellerProductEntity product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onDuplicate;
  final VoidCallback onTogglePause;

  const AppProductCard({
    super.key,
    required this.product,
    required this.onEdit,
    required this.onDelete,
    required this.onDuplicate,
    required this.onTogglePause,
  });

  String _statusLabel(ProductStatus status) {
    switch (status) {
      case ProductStatus.published:
        return 'منشور';
      case ProductStatus.draft:
        return 'مسودة';
      case ProductStatus.paused:
        return 'موقوف';
    }
  }

  Color _statusColor(ProductStatus status, AppColors colors) {
    switch (status) {
      case ProductStatus.published:
        return colors.snackBarGreenSuccess;
      case ProductStatus.draft:
        return colors.subTextGreyColor;
      case ProductStatus.paused:
        return colors.snackBarYellowAlert;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Dismissible(
      key: ValueKey(product.id),
      background: _swipeBg(colors, isDelete: true),
      secondaryBackground: _swipeBg(colors, isDelete: false),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.endToStart) {
          return _confirmDelete(context, colors);
        }
        onTogglePause();
        return false;
      },
      onDismissed: (_) => onDelete(),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
        height: 80.h,
        decoration: BoxDecoration(
          color: colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: colors.black.withValues(alpha: 0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: 10.w),
            _productImage(colors),
            SizedBox(width: 10.w),
            Expanded(child: _productInfo(colors)),
            SizedBox(width: 8.w),
            _rightSection(colors),
            _menuButton(colors),
          ],
        ),
      ),
    );
  }

  Widget _productImage(AppColors colors) {
    return Container(
      width: 60.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: colors.greyWhite,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: product.images.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                product.images.first,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.image_outlined,
                  color: colors.disableGray,
                  size: 24.r,
                ),
              ),
            )
          : Icon(Icons.image_outlined, color: colors.disableGray, size: 24.r),
    );
  }

  Widget _productInfo(AppColors colors) {
    final sColor = _statusColor(product.status, colors);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          product.title,
          style: AppTextStyle.s14_w700(color: colors.textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        if (product.sku != null)
          Text(product.sku!,
              style: AppTextStyle.s10_w400(color: colors.subTextGreyColor)),
        SizedBox(height: 4.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: sColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Text(
            _statusLabel(product.status),
            style: AppTextStyle.s9_w400(color: sColor),
          ),
        ),
      ],
    );
  }

  Widget _rightSection(AppColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${product.price.toStringAsFixed(0)} ج.م',
          style: AppTextStyle.s14_w700(color: colors.tealColor),
        ),
        SizedBox(height: 6.h),
        StockBadgeWidget(stockQty: product.stockQty),
      ],
    );
  }

  Widget _menuButton(AppColors colors) {
    return PopupMenuButton<String>(
      color: colors.white,
      icon: Icon(Icons.more_vert, color: colors.subTextGreyColor, size: 20.r),
      onSelected: (v) {
        switch (v) {
          case 'edit':
            onEdit();
          case 'duplicate':
            onDuplicate();
          case 'delete':
            onDelete();
          case 'pause':
            onTogglePause();
        }
      },
      itemBuilder: (ctx) {
        final c = AppColors.of(ctx);
        return [
          PopupMenuItem(
              value: 'edit',
              child: Text('تعديل',
                  style: AppTextStyle.s14_w400(color: c.textColor))),
          PopupMenuItem(
              value: 'duplicate',
              child:
                  Text('نسخ', style: AppTextStyle.s14_w400(color: c.textColor))),
          PopupMenuItem(
              value: 'pause',
              child: Text('إيقاف مؤقت',
                  style: AppTextStyle.s14_w400(color: c.textColor))),
          PopupMenuItem(
              value: 'delete',
              child: Text('حذف',
                  style: AppTextStyle.s14_w400(color: c.dangerColor))),
        ];
      },
    );
  }

  Widget _swipeBg(AppColors colors, {required bool isDelete}) {
    return Container(
      alignment: isDelete ? Alignment.centerLeft : Alignment.centerRight,
      color: isDelete ? colors.dangerColor : colors.sellerOrange,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Icon(
        isDelete ? Icons.delete_outline : Icons.edit_outlined,
        color: colors.white,
        size: 24.r,
      ),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context, AppColors colors) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.white,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppTextStyle.s16_w700(color: colors.textColor),
        contentTextStyle:
            AppTextStyle.s14_w400(color: colors.subTextGreyColor),
        title: const Text('حذف المنتج'),
        content: Text('هل أنت متأكد من حذف "${product.title}"؟'),
        actions: [
          AppTextButton.minCustom(
            text: 'إلغاء',
            bgColor: Colors.transparent,
            txtColor: colors.subTextGreyColor,
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          AppTextButton.minCustom(
            text: 'حذف',
            bgColor: Colors.transparent,
            txtColor: colors.dangerColor,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
  }
}
