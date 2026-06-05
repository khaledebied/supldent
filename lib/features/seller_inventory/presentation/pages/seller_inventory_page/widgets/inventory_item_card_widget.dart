part of 'seller_inventory_page_widgets_imports.dart';

class InventoryItemCardWidget extends StatefulWidget {
  final InventoryItemEntity item;
  final Future<void> Function(int quantity) onSave;

  const InventoryItemCardWidget({
    super.key,
    required this.item,
    required this.onSave,
  });

  @override
  State<InventoryItemCardWidget> createState() =>
      _InventoryItemCardWidgetState();
}

class _InventoryItemCardWidgetState extends State<InventoryItemCardWidget> {
  late int _localQty;

  @override
  void initState() {
    super.initState();
    _localQty = widget.item.currentStock;
  }

  @override
  void didUpdateWidget(InventoryItemCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.currentStock != widget.item.currentStock) {
      _localQty = widget.item.currentStock;
    }
  }

  bool get _isChanged => _localQty != widget.item.currentStock;

  Color _stockColor(AppColors colors) {
    if (_localQty == 0) return colors.snackBarRedError;
    if (_localQty < widget.item.threshold) return colors.sellerAmberGradientStart;
    return colors.snackBarGreenSuccess;
  }

  void _decrement() {
    if (_localQty > 0) setState(() => _localQty--);
  }

  void _increment() {
    setState(() => _localQty++);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final stockColor = _stockColor(colors);

    return Container(
      height: 64.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.medication_outlined,
              size: 22.r,
              color: colors.subTextGreyColor,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.item.productName,
                  style: AppTextStyle.s12_w700(color: colors.textColor),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 7.h),
                Text(
                  widget.item.sku,
                  style:
                      AppTextStyle.s10_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          _buildQtyControls(colors, stockColor),
          if (_isChanged) ...[
            SizedBox(width: 8.w),
            AsyncButton(
              text: 'حفظ',
              bgColor: colors.sellerOrange,
              txtColor: colors.white,
              height: 32,
              width: 52,
              textSize: 12,
              onPressed: () => widget.onSave(_localQty),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQtyControls(AppColors colors, Color stockColor) {
    return Row(
      children: [
        _QtyButton(
          icon: Icons.remove,
          onTap: _decrement,
          colors: colors,
        ),
        SizedBox(width: 6.w),
        Text(
          '$_localQty',
          style: AppTextStyle.s16_w700(color: stockColor),
        ),
        SizedBox(width: 6.w),
        _QtyButton(
          icon: Icons.add,
          onTap: _increment,
          colors: colors,
        ),
      ],
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final AppColors colors;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26.r,
        height: 26.r,
        decoration: BoxDecoration(
          color: colors.sellerOrange.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 16.r,
          color: colors.sellerOrange,
        ),
      ),
    );
  }
}
