part of 'seller_inventory_page_widgets_imports.dart';

class BulkUpdateSheetWidget extends StatefulWidget {
  final List<InventoryItemEntity> items;
  final Future<bool> Function(Map<String, int> updates) onSaveAll;

  const BulkUpdateSheetWidget({
    super.key,
    required this.items,
    required this.onSaveAll,
  });

  @override
  State<BulkUpdateSheetWidget> createState() => _BulkUpdateSheetWidgetState();
}

class _BulkUpdateSheetWidgetState extends State<BulkUpdateSheetWidget> {
  late final Map<String, int> _localQtys;

  @override
  void initState() {
    super.initState();
    _localQtys = {
      for (final item in widget.items) item.productId: item.currentStock,
    };
  }

  Map<String, int> get _changedItems {
    return Map.fromEntries(
      _localQtys.entries.where((entry) {
        final original = widget.items
            .firstWhere((i) => i.productId == entry.key)
            .currentStock;
        return entry.value != original;
      }),
    );
  }

  int get _changedCount => _changedItems.length;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: colors.white,
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            children: [
              _buildHandle(colors),
              _buildTitle(colors),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: widget.items.length,
                  itemBuilder: (context, index) =>
                      _buildItem(context, widget.items[index], colors),
                ),
              ),
              _buildSaveButton(colors),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHandle(AppColors colors) {
    return Container(
      margin: EdgeInsets.only(top: 10.h, bottom: 4.h),
      width: 40.w,
      height: 4.h,
      decoration: BoxDecoration(
        color: colors.disableGray.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }

  Widget _buildTitle(AppColors colors) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          Text(
            'تحديث المخزون دفعة واحدة',
            style: AppTextStyle.s16_w700(color: colors.textColor),
          ),
          const Spacer(),
          if (_changedCount > 0)
            Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: colors.sellerOrange,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                '$_changedCount تغيير',
                style: const AppTextStyle.s11_w500(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildItem(
    BuildContext context,
    InventoryItemEntity item,
    AppColors colors,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: AppTextStyle.s12_w700(color: colors.textColor),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  item.sku,
                  style:
                      AppTextStyle.s10_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          _BulkQtyControl(
            quantity: _localQtys[item.productId] ?? item.currentStock,
            onChanged: (qty) {
              setState(() => _localQtys[item.productId] = qty);
            },
            colors: colors,
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton(AppColors colors) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
      child: AsyncButton(
        text: _changedCount > 0
            ? 'حفظ الكل ($_changedCount منتج)'
            : 'حفظ الكل',
        bgColor: colors.sellerOrange,
        txtColor: colors.white,
        enabled: _changedCount > 0,
        onPressed: () async {
          final updates = _changedItems;
          if (updates.isEmpty) return;
          final nav = Navigator.of(context);
          final success = await widget.onSaveAll(updates);
          if (success) nav.pop();
        },
      ),
    );
  }
}

class _BulkQtyControl extends StatelessWidget {
  final int quantity;
  final ValueChanged<int> onChanged;
  final AppColors colors;

  const _BulkQtyControl({
    required this.quantity,
    required this.onChanged,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            if (quantity > 0) onChanged(quantity - 1);
          },
          child: Container(
            width: 28.r,
            height: 28.r,
            decoration: BoxDecoration(
              color: colors.sellerOrange.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.remove, size: 16.r, color: colors.sellerOrange),
          ),
        ),
        SizedBox(width: 10.w),
        SizedBox(
          width: 32.w,
          child: Text(
            '$quantity',
            style: AppTextStyle.s14_w700(color: colors.textColor),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: () => onChanged(quantity + 1),
          child: Container(
            width: 28.r,
            height: 28.r,
            decoration: BoxDecoration(
              color: colors.sellerOrange.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.add, size: 16.r, color: colors.sellerOrange),
          ),
        ),
      ],
    );
  }
}
