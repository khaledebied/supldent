import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/product_entity.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:flutter_tdd/core/widgets/product_card_widget.dart';

class ProductGridWidget extends StatelessWidget {
  final List<ProductEntity> products;
  final bool hasMore;
  final bool isLoadingMore;
  final int totalCount;
  final Map<String, CartButtonState> cartStates;
  final Future<void> Function(String) onAddToCart;
  final VoidCallback onLoadMore;

  const ProductGridWidget({
    super.key,
    required this.products,
    required this.hasMore,
    required this.isLoadingMore,
    required this.totalCount,
    required this.cartStates,
    required this.onAddToCart,
    required this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (products.isEmpty) {
      return _EmptyProducts(colors: colors);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Text(
            '$totalCount منتج',
            style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
          ),
        ),
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 12.h,
            mainAxisExtent: 262.h,
          ),
          itemCount: products.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, index) {
            final product = products[index];
            return ProductCardWidget(
              product: product,
              cartState:
                  cartStates[product.id] ?? CartButtonState.idle,
              onTap: () {},
              onCartTap: () => onAddToCart(product.id),
              onFavoriteTap: () {},
            );
          },
        ),
        if (hasMore) ...[
          SizedBox(height: 16.h),
          Center(
            child: isLoadingMore
                ? SizedBox(
                    width: 24.r,
                    height: 24.r,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.primary,
                    ),
                  )
                : GestureDetector(
                    onTap: onLoadMore,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: colors.primary.withValues(alpha: 0.4)),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        'تحميل المزيد',
                        style:
                            AppTextStyle.s13_w500(color: colors.primary),
                      ),
                    ),
                  ),
          ),
          SizedBox(height: 16.h),
        ],
      ],
    );
  }
}

class _EmptyProducts extends StatelessWidget {
  final AppColors colors;
  const _EmptyProducts({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 60.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64.r,
              color: colors.primary.withValues(alpha: 0.3),
            ),
            SizedBox(height: 16.h),
            Text(
              'لم يتم العثور على منتجات',
              style: AppTextStyle.s16_w500(color: colors.textGreyColor),
            ),
            SizedBox(height: 8.h),
            Text(
              'حاول تعديل الفلاتر أو البحث بكلمات أخرى',
              style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
