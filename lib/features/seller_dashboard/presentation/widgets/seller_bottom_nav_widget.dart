import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class SellerBottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final int pendingCount;
  final ValueChanged<int> onTap;

  const SellerBottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.pendingCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: colors.sellerOrange,
      unselectedItemColor: colors.subTextGreyColor,
      backgroundColor: colors.white,
      elevation: 8,
      selectedFontSize: 12.sp,
      unselectedFontSize: 12.sp,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home_rounded),
          label: 'الرئيسية',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2_outlined),
          activeIcon: Icon(Icons.inventory_2_rounded),
          label: 'منتجاتي',
        ),
        BottomNavigationBarItem(
          icon: _OrdersIcon(count: pendingCount, active: false),
          activeIcon: _OrdersIcon(count: pendingCount, active: true),
          label: 'الطلبات',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline_rounded),
          activeIcon: Icon(Icons.person_rounded),
          label: 'حسابي',
        ),
      ],
    );
  }
}

class _OrdersIcon extends StatelessWidget {
  const _OrdersIcon({required this.count, required this.active});

  final int count;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(active
            ? Icons.receipt_long_rounded
            : Icons.receipt_long_outlined),
        if (count > 0)
          Positioned(
            right: -6,
            top: -4,
            child: Container(
              padding: EdgeInsets.all(3.r),
              decoration: BoxDecoration(
                color: colors.sellerOrange,
                shape: BoxShape.circle,
              ),
              constraints: BoxConstraints(minWidth: 16.r, minHeight: 16.r),
              child: Text(
                '$count',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
