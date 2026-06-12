part of '../search_page_imports.dart';

class _SearchHistoryWidget extends StatelessWidget {
  final List<String> history;
  final ValueChanged<String> onTap;
  final ValueChanged<String> onRemove;
  final VoidCallback onClearAll;

  const _SearchHistoryWidget({
    required this.history,
    required this.onTap,
    required this.onRemove,
    required this.onClearAll,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (history.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 48.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_rounded,
                size: 52.r, color: colors.primary.withValues(alpha: 0.25)),
            SizedBox(height: 14.h),
            Text(
              'لا يوجد سجل بحث',
              style: AppTextStyle.s15_w400(color: colors.subTextGreyColor),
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
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('عمليات البحث السابقة',
                  style: AppTextStyle.s14_w700(color: colors.textColor)),
              GestureDetector(
                onTap: onClearAll,
                child: Text('مسح الكل',
                    style:
                        AppTextStyle.s12_w500(color: colors.dangerColor)),
              ),
            ],
          ),
        ),
        ...history.map(
          (query) => ListTile(
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
            leading: Icon(Icons.history_rounded,
                size: 18.r, color: colors.subTextGreyColor),
            title: Text(query,
                style: AppTextStyle.s14_w400(color: colors.textColor)),
            trailing: GestureDetector(
              onTap: () => onRemove(query),
              child: Icon(Icons.close_rounded,
                  size: 16.r, color: colors.subTextGreyColor),
            ),
            onTap: () => onTap(query),
          ),
        ),
      ],
    );
  }
}
