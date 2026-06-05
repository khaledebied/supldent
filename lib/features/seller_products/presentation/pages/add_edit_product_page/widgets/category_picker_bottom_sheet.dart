part of 'add_edit_product_page_widgets_imports.dart';

class CategoryPickerBottomSheet extends StatelessWidget {
  const CategoryPickerBottomSheet({
    super.key,
    required this.categories,
    required this.onSelected,
  });

  final List<CategoryEntity> categories;
  final void Function(String id, String name) onSelected;

  static Future<void> show(
    BuildContext context, {
    required List<CategoryEntity> categories,
    required void Function(String id, String name) onSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (_) => CategoryPickerBottomSheet(
        categories: categories,
        onSelected: onSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocProvider(
      create: (_) => GenericBloc<List<CategoryEntity>>(categories),
      child: Builder(
        builder: (ctx) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              color: colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            ),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 10.h),
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: colors.disableGray,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Text(
                    'اختر الفئة',
                    style: AppTextStyle.s16_w700(color: colors.textColor),
                  ),
                ),
                Divider(height: 1, color: colors.greyWhite),
                Expanded(
                  child: BlocBuilder<GenericBloc<List<CategoryEntity>>,
                      GenericState<List<CategoryEntity>>>(
                    builder: (bCtx, state) {
                      final current = state.data;
                      return ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        itemCount: current.length,
                        itemBuilder: (_, i) {
                          final cat = current[i];
                          final hasChildren = cat.children.isNotEmpty;
                          return ListTile(
                            title: Text(
                              cat.name,
                              style:
                                  AppTextStyle.s14_w500(color: colors.textColor),
                            ),
                            trailing: hasChildren
                                ? Icon(Icons.chevron_right,
                                    color: colors.subTextGreyColor)
                                : null,
                            onTap: () {
                              if (hasChildren) {
                                bCtx
                                    .read<GenericBloc<List<CategoryEntity>>>()
                                    .onUpdateData(cat.children);
                              } else {
                                onSelected(cat.id, cat.name);
                                Navigator.of(context).pop();
                              }
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
