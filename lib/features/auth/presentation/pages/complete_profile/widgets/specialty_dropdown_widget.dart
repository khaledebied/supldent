part of 'complete_profile_page_widgets_imports.dart';

class SpecialtyDropdownWidget extends StatelessWidget {
  const SpecialtyDropdownWidget({
    super.key,
    required this.initialValue,
    required this.label,
    required this.items,
    required this.colors,
    required this.onChanged,
    required this.validator,
  });

  final String? initialValue;
  final String label;
  final List<String> items;
  final AppColors colors;
  final ValueChanged<String?> onChanged;
  final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14.r);
    return DropdownButtonFormField<String>(
      initialValue: initialValue,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon:
            Icon(Icons.work_outline_rounded, color: colors.primary, size: 20.r),
        labelStyle: AppTextStyle.s14_w400(color: colors.subTextGreyColor),
        filled: true,
        fillColor: colors.background,
        contentPadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        border: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.disableGray)),
        enabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.disableGray)),
        focusedBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.primary, width: 1.5)),
        errorBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.dangerColor)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.dangerColor, width: 1.5)),
        errorStyle: AppTextStyle.s12_w400(color: colors.dangerColor),
      ),
      style: AppTextStyle.s16_w400(color: colors.textColor),
      dropdownColor: colors.white,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
    );
  }
}
