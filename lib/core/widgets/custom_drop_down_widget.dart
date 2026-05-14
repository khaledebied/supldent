// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
//
// class CustomDropDownWidget<T> {
//   Widget show({
//     required List<DropdownMenuEntryItem<T>> dropdownMenuEntries,
//     required T? initialSelection,
//     required Function(T?)? onSelected,
//     required String icon,
//     required Function(T? value) validate,
//     bool showIcon = true,
//     double? width,
//     String? hintText,
//   }) {
//     final mediaQuery = MediaQueryData.fromView(WidgetsBinding.instance.window);
//     final double screenWidth = mediaQuery.size.width;
//
//     const RotatedBox selectedTrailingIcon = RotatedBox(
//       quarterTurns: 45,
//       child: Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xff858b94)),
//     );
//
//     final InputDecoration decoration = InputDecoration(
//       fillColor: Colors.white,
//       filled: true,
//       contentPadding: const EdgeInsets.all(15).r,
//       border: const OutlineInputBorder(
//         borderRadius: BorderRadius.all(Radius.circular(8)),
//         borderSide: BorderSide(color: Colors.transparent),
//       ),
//       enabledBorder: const OutlineInputBorder(
//         borderRadius:  BorderRadius.all(Radius.circular(8)),
//         borderSide: BorderSide(color: Colors.transparent),
//       ),
//       focusedBorder:  OutlineInputBorder(
//         borderRadius: const BorderRadius.all(Radius.circular(8)),
//         borderSide: BorderSide(color: AppColors.noContextInstance.primary),
//       ),
//       errorBorder: const OutlineInputBorder(
//         borderRadius: BorderRadius.all(Radius.circular(8)),
//         borderSide: BorderSide(color: AppColors.snackBarRedError),
//       ),
//       hintStyle: TextStyle(
//         fontSize: screenWidth < 600 ? 14.0 : 16.0,
//         color: Colors.grey[600],
//       ),
//       hintText: hintText,
//     );
//
//     return DropdownButtonFormField2<T>(
//       validator: (val){
//         if (val == null) {
//           return "الرجاء اختيار القيمة";
//         }
//       },
//       items: dropdownMenuEntries.map((entry) {
//         return DropdownMenuItem<T>(
//           value: entry.value,
//           child: entry.child,
//         );
//       }).toList(),
//
//       buttonStyleData: const ButtonStyleData(height: 28, elevation: 0),
//       value: initialSelection,
//       onChanged: onSelected,
//
//       decoration: decoration.copyWith(
//         prefixIcon: showIcon == true ?  Padding(
//           padding: const EdgeInsets.all(5.0).r,
//           child: SvgPicture.asset(
//             icon,
//           ),
//         ) : null,
//         suffixIcon: selectedTrailingIcon,
//       ),
//       // dropdownColor: Colors.white,
//     );
//   }
// }
//
// class DropdownMenuEntryItem<T> {
//   final T value;
//   final Widget child;
//
//   DropdownMenuEntryItem({required this.value, required this.child});
// }
