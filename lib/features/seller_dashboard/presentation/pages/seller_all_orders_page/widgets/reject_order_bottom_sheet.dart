part of 'seller_all_orders_page_widgets_imports.dart';

class RejectOrderBottomSheet extends StatefulWidget {
  const RejectOrderBottomSheet({super.key, required this.onConfirm});

  final Future<void> Function(String reason) onConfirm;

  static Future<void> show(
    BuildContext context,
    Future<void> Function(String reason) onConfirm,
  ) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => RejectOrderBottomSheet(onConfirm: onConfirm),
    );
  }

  @override
  State<RejectOrderBottomSheet> createState() =>
      _RejectOrderBottomSheetState();
}

class _RejectOrderBottomSheetState extends State<RejectOrderBottomSheet> {
  int? _selectedIndex;
  final _otherController = TextEditingController();

  static const _reasons = [
    'المنتج غير متاح',
    'مشكلة في العنوان',
    'مشكلة في الدفع',
    'أخرى',
  ];

  String? get _resolvedReason {
    if (_selectedIndex == null) return null;
    if (_selectedIndex == 3) {
      final custom = _otherController.text.trim();
      return custom.isEmpty ? null : custom;
    }
    return _reasons[_selectedIndex!];
  }

  bool get _canSubmit {
    if (_selectedIndex == null) return false;
    if (_selectedIndex == 3) return _otherController.text.trim().isNotEmpty;
    return true;
  }

  @override
  void dispose() {
    _otherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, bottomInset + 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: colors.disableGray,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'رفض الطلب',
            style: AppTextStyle.s18_w700(color: colors.textColor),
          ),
          SizedBox(height: 4.h),
          Text(
            'اختر سبب الرفض',
            style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
          ),
          SizedBox(height: 8.h),
          ..._reasons.asMap().entries.map((entry) {
            final i = entry.key;
            return RadioListTile<int>(
              value: i,
              groupValue: _selectedIndex,
              onChanged: (val) => setState(() => _selectedIndex = val),
              title: Text(
                _reasons[i],
                style: AppTextStyle.s14_w400(color: colors.textColor),
              ),
              activeColor: colors.dangerColor,
              contentPadding: EdgeInsets.zero,
              dense: true,
            );
          }),
          if (_selectedIndex == 3) ...[
            SizedBox(height: 4.h),
            TextField(
              controller: _otherController,
              onChanged: (_) => setState(() {}),
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'اكتب السبب هنا...',
                hintStyle:
                    AppTextStyle.s13_w400(color: colors.subTextGreyColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: colors.disableGray),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: colors.dangerColor),
                ),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              ),
            ),
          ],
          SizedBox(height: 16.h),
          AsyncButton(
            text: 'تأكيد الرفض',
            bgColor: colors.dangerColor,
            txtColor: colors.white,
            enabled: _canSubmit,
            onPressed: _canSubmit
                ? () async {
                    await widget.onConfirm(_resolvedReason!);
                    if (context.mounted) Navigator.pop(context);
                  }
                : null,
          ),
          SizedBox(height: 10.h),
          Center(
            child: Text(
              'سيتم إشعار العميل بسبب الرفض',
              style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
            ),
          ),
        ],
      ),
    );
  }
}
