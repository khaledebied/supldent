part of '../search_page_imports.dart';

class _SearchSuggestionsWidget extends StatelessWidget {
  final List<String> suggestions;
  final String query;
  final ValueChanged<String> onTap;

  const _SearchSuggestionsWidget({
    required this.suggestions,
    required this.query,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (suggestions.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Center(
          child: Text(
            'لا توجد اقتراحات',
            style: AppTextStyle.s14_w400(color: colors.subTextGreyColor),
          ),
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
            'اقتراحات لـ "$query"',
            style: AppTextStyle.s13_w500(color: colors.subTextGreyColor),
          ),
        ),
        ...suggestions.map(
          (s) => ListTile(
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
            leading: Icon(Icons.search_rounded,
                size: 18.r, color: colors.primary.withValues(alpha: 0.6)),
            title: Text(s,
                style: AppTextStyle.s14_w400(color: colors.textColor)),
            trailing: Icon(Icons.north_west_rounded,
                size: 14.r, color: colors.subTextGreyColor),
            onTap: () => onTap(s),
          ),
        ),
      ],
    );
  }
}
