import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/enums/cart_button_state.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/product_entity.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductEntity product;
  final CartButtonState cartState;
  final VoidCallback onTap;
  final VoidCallback onCartTap;
  final VoidCallback onFavoriteTap;
  final bool isCompact;

  const ProductCardWidget({
    super.key,
    required this.product,
    required this.cartState,
    required this.onTap,
    required this.onCartTap,
    required this.onFavoriteTap,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.07),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ImageSection(product: product, isCompact: isCompact, colors: colors),
            Padding(
              padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 6.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.title,
                    style: AppTextStyle.s12_w700(color: colors.textColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    product.sellerName,
                    style: AppTextStyle.s10_w400(color: colors.subTextGreyColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.h),
                  _RatingRow(product: product, colors: colors),
                  SizedBox(height: 5.h),
                  _PriceRow(product: product, colors: colors),
                  SizedBox(height: 20.h),
                  _CartButton(
                    state: cartState,
                    onTap: onCartTap,
                    colors: colors,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Image section ────────────────────────────────────────────────────────────

class _ImageSection extends StatelessWidget {
  final ProductEntity product;
  final bool isCompact;
  final AppColors colors;

  const _ImageSection({
    required this.product,
    required this.isCompact,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
          child: Container(
            height: isCompact ? 98.h : 125.h,
            width: double.infinity,
            color: colors.background,
            child: product.imageUrl != null
                ? Image.network(
                    product.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _PlaceholderImage(colors: colors),
                  )
                : _PlaceholderImage(colors: colors),
          ),
        ),
        // Subtle gradient overlay at image bottom for depth
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 30.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  colors.white.withValues(alpha: 0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        // Discount badge
        if (product.hasDiscount)
          Positioned(
            top: 8.r,
            left: 8.r,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.dangerColor, const Color(0xFFE53935)],
                ),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                '${product.discountPercent.toInt()}٪-',
                style: const AppTextStyle.s10_w700(color: Colors.white),
              ),
            ),
          ),
        // Favorite button
        Positioned(
          top: 8.r,
          right: 8.r,
          child: GestureDetector(
            onTap: () {},
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 30.r,
              height: 30.r,
              decoration: BoxDecoration(
                color: colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                product.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: product.isFavorite ? colors.dangerColor : colors.subTextGreyColor,
                size: 15.r,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Rating row ───────────────────────────────────────────────────────────────

class _RatingRow extends StatelessWidget {
  final ProductEntity product;
  final AppColors colors;

  const _RatingRow({required this.product, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.star_rounded, color: const Color(0xFFFFB300), size: 13.r),
        SizedBox(width: 2.w),
        Text(
          '${product.rating}',
          style: const AppTextStyle.s10_w700(color: Color(0xFFFFB300)),
        ),
        SizedBox(width: 3.w),
        Text(
          '(${product.ratingCount})',
          style: AppTextStyle.s9_w400(color: colors.subTextGreyColor),
        ),
      ],
    );
  }
}

// ─── Price row ────────────────────────────────────────────────────────────────

class _PriceRow extends StatelessWidget {
  final ProductEntity product;
  final AppColors colors;

  const _PriceRow({required this.product, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${product.price.toInt()} ج.م',
          style: AppTextStyle.s14_w700(color: colors.primary),
        ),
        if (product.hasDiscount) ...[
          SizedBox(width: 5.w),
          Padding(
            padding: EdgeInsets.only(bottom: 1.h),
            child: Text(
              '${product.originalPrice!.toInt()}',
              style: AppTextStyle.s10_w400(
                color: colors.subTextGreyColor,
              ).copyWith(decoration: TextDecoration.lineThrough),
            ),
          ),
        ],
      ],
    );
  }
}

// ─── Cart button ──────────────────────────────────────────────────────────────

class _CartButton extends StatelessWidget {
  final CartButtonState state;
  final VoidCallback onTap;
  final AppColors colors;

  const _CartButton({
    required this.state,
    required this.onTap,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final isAdded = state == CartButtonState.added;
    final isLoading = state == CartButtonState.loading;

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: 34.h,
        decoration: BoxDecoration(
          gradient: isLoading
              ? null
              : LinearGradient(
                  colors: isAdded
                      ? [const Color(0xFF2E7D32), const Color(0xFF43A047)]
                      : [colors.primary, colors.tealColor],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                ),
          color: isLoading ? colors.primary.withValues(alpha: 0.40) : null,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: isLoading
              ? null
              : [
                  BoxShadow(
                    color: (isAdded ? const Color(0xFF2E7D32) : colors.primary)
                        .withValues(alpha: 0.28),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: animation,
            child: FadeTransition(opacity: animation, child: child),
          ),
          child: isLoading
              ? SizedBox(
                  key: const ValueKey('loading'),
                  width: 15.r,
                  height: 15.r,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : isAdded
                  ? Row(
                      key: const ValueKey('added'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_rounded,
                            color: Colors.white, size: 14.r),
                        SizedBox(width: 4.w),
                        const Text(
                          'أُضيف للسلة',
                          style: AppTextStyle.s11_w500(color: Colors.white),
                        ),
                      ],
                    )
                  : Row(
                      key: const ValueKey('idle'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.shopping_cart_outlined,
                            color: Colors.white, size: 14.r),
                        SizedBox(width: 4.w),
                        const Text(
                          'أضف للسلة',
                          style: AppTextStyle.s11_w500(color: Colors.white),
                        ),
                      ],
                    ),
        ),
      ),
    );
  }
}

// ─── Placeholder image ────────────────────────────────────────────────────────

class _PlaceholderImage extends StatelessWidget {
  final AppColors colors;
  const _PlaceholderImage({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colors.primary.withValues(alpha: 0.05),
      child: Center(
        child: Icon(
          Icons.medical_services_rounded,
          color: colors.primary.withValues(alpha: 0.25),
          size: 38.r,
        ),
      ),
    );
  }
}
