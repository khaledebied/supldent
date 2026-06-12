part of '../search_page_imports.dart';

class _SearchResultsWidget extends StatelessWidget {
  final ProductsPageEntity page;
  final Map<String, CartButtonState> cartStates;
  final Future<void> Function(String) onAddToCart;

  const _SearchResultsWidget({
    required this.page,
    required this.cartStates,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (page.products.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 60.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off_rounded,
                size: 64.r,
                color: colors.primary.withValues(alpha: 0.25)),
            SizedBox(height: 16.h),
            Text('لا توجد نتائج',
                style: AppTextStyle.s16_w500(color: colors.textGreyColor)),
            SizedBox(height: 8.h),
            Text(
              'جرب البحث بكلمات مختلفة',
              style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Text(
            '${page.totalCount} نتيجة',
            style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
          ),
        ),
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 0.55,
          ),
          itemCount: page.products.length,
          itemBuilder: (_, index) {
            final product = page.products[index];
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
        SizedBox(height: 16.h),
      ],
    );
  }
}
