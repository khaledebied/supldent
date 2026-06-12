part of 'categories_page_imports.dart';

@RoutePage()
class CategoriesPage extends StatelessWidget {
  final List<CategoryEntity> categories;

  const CategoriesPage({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: const DefaultAppBar(title: 'الأقسام'),
      body: Stack(
        children: [
          // Pattern 1 — subtle gradient backdrop
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.primary.withValues(alpha: 0.07),
                    colors.background,
                  ],
                  stops: const [0.0, 0.35],
                ),
              ),
            ),
          ),
          Positioned(
            top: -60.r,
            right: -60.r,
            child: _DecorativeCircle(
                size: 180.r,
                color: colors.primary.withValues(alpha: 0.05)),
          ),
          Positioned(
            bottom: -50.r,
            left: -50.r,
            child: _DecorativeCircle(
                size: 150.r,
                color: colors.tealColor.withValues(alpha: 0.05)),
          ),
          // Grid
          GridView.builder(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              mainAxisExtent: 128.h,
            ),
            itemCount: categories.length,
            itemBuilder: (_, i) => _CategoryCard(
              category: categories[i],
              colors: colors,
              onTap: () => context.router.push(CatalogRoute(
                categoryId: categories[i].id,
                categoryTitle: categories[i].name,
              )),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Category card ────────────────────────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  final CategoryEntity category;
  final AppColors colors;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.07),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50.r,
              height: 50.r,
              decoration: BoxDecoration(
                color: category.color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(category.icon, color: category.color, size: 24.r),
            ),
            SizedBox(height: 8.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Text(
                category.name,
                style: AppTextStyle.s10_w700(color: colors.textColor),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              '${category.productCount} منتج',
              style: AppTextStyle.s9_w400(color: colors.subTextGreyColor),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Decorative circle ────────────────────────────────────────────────────────

class _DecorativeCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _DecorativeCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}
