import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:get_it/get_it.dart';


abstract class AppBottomSheets {
  const AppBottomSheets._();

  static Future<T?> showScrollableBodyFixedHeaderSheet<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: true,
        isScrollControlled: true,
        enableDrag: true,
        builder: builder);
  }

  static Future<T?> showScrollableBody<T>(
      {required BuildContext context,
      required WidgetBuilder builder,
      BoxConstraints? constraints}) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: context.colors.white,
      isDismissible: false,
      isScrollControlled: true,
      enableDrag: false,
      constraints: constraints,
      shape: const OutlineInputBorder(
        borderRadius: Dimens.sheetBorderRadius,
        borderSide: BorderSide.none,
      ),
      builder: builder,
    );
  }


}

class SheetActionButton {
  final String title;
  final VoidCallback onPressed;

  const SheetActionButton({required this.title, required this.onPressed});

  factory SheetActionButton.cancel() {
    return SheetActionButton(
        title: Translate.s.cancel, onPressed: () => GetIt.instance<AppRouter>().pop());
  }
}
