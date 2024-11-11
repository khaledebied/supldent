import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/new_device_login_sheet_view.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/political_bottom_sheet_view.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/success_bottom_sheet_view.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/use_biometric_sheet_view.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/waiting_list_bottom_sheet_view.dart';
import 'package:get_it/get_it.dart';

import '../../../res.dart';
import '../../constants/gaps.dart';
import '../../theme/text/app_text_style.dart';
import 'error_bottom_sheet_view.dart';

abstract class AppBottomSheets {
  const AppBottomSheets._();

  static Future<T?> showScrollableBodyFixedHeaderSheet<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    return showModalBottomSheet<T>(context: context, backgroundColor: Colors.transparent, isDismissible: false,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
            borderRadius: Dimens.sheetBorderRadius),
        enableDrag: false, builder: builder);
  }

  static Future<T?> showErrorBottomSheet<T>({
    required BuildContext context,
    required String errorTitle,
     String? title,
    bool isDismissible = false,
    Function()? onDismiss,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: isDismissible,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return ErrorBottomSheetView(errorTitle: errorTitle,title: title,);
        }).then((value) {
      if (onDismiss != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          onDismiss;
        });
      }
      return null;
    });
  }
  static Future<T?> showSuccessBottomSheet<T>({
    required BuildContext context,
    required String message,
    bool isDismissible = false,
    Function()? onDismiss,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: isDismissible,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(
            borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return SuccessBottomSheetView(message: message);
        }).then((value) {
      if (onDismiss != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          onDismiss;
        });
      }
      return null;
    });
  }
  static Future<T?> showPoliticalBottomSheet<T>({
    required BuildContext context,
    bool isDismissible = false,
    Function()? onDismiss,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: isDismissible,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(
            borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return const PoliticalBottomSheetView();
        }).then((value) {
      if (onDismiss != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          onDismiss;
        });
      }
      return null;
    });
  }
  static Future<T?> showWaitingListBottomSheet<T>({
    required BuildContext context,
    required String errorTitle,
    bool isDismissible = false,
    Function()? onDismiss,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: isDismissible,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(
            borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return  WaitingListBottomSheetView(errorTitle: errorTitle);
        }).then((value) {
      if (onDismiss != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          onDismiss;
        });
      }
      return null;
    });
  }
  static Future<T?> showNewDeviceLoginBottomSheet<T>({
    required BuildContext context,
    required String errorTitle,
    required Function() onTap,
    bool isDismissible = false,
    Function()? onDismiss,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: isDismissible,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(
            borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return  NewDeviceLoginSheetView(errorTitle: errorTitle, onTap:onTap,);
        }).then((value) {
      if (onDismiss != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          onDismiss;
        });
      }
      return null;
    });
  }
static Future<T?> showUseBiometricSheet<T>({
    required BuildContext context,
    required Function() onUserSelectBiometricPressed,
    required Function() onUserSelectDisablePressed,
    bool isDismissible = false,
    Function()? onDismiss,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: isDismissible,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(
            borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return  UseBiometricSheetView(onUserSelectBiometricPressed: onUserSelectBiometricPressed, onUserSelectDisablePressed: onUserSelectDisablePressed,);
        }).then((value) {
      if (onDismiss != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          onDismiss;
        });
      }
      return null;
    });
  }

  static Future<T?> showScrollableBody<T>({required BuildContext context, required WidgetBuilder builder, BoxConstraints? constraints}) {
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

  static Future<T?> showCustomErrorSheet<T>(
    Widget? actionButtons, {
    required BuildContext context,
    required String errorTitle,
    bool isDismissible = false,
  }) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: true,
        isScrollControlled: false,
        enableDrag: false,
        shape: const RoundedRectangleBorder(borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return ErrorBottomSheetView(
            errorTitle: errorTitle,
            actionButtons: actionButtons,
          );
        });
  }

  static Future<T?> showBasicSheet<T>({required Widget child, required BuildContext context}) {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isDismissible: true,
        isScrollControlled: true,
        enableDrag: false,
        shape: const RoundedRectangleBorder(borderRadius: Dimens.sheetBorderRadius),
        builder: (context) {
          return Container(
            width: MediaQuery.sizeOf(context).width,
            margin: EdgeInsets.symmetric(
              horizontal: 0.w,
            ),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.w),
            decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: child,
          );
        });
  }
}

class SheetActionButton {
  final String title;
  final VoidCallback onPressed;

  const SheetActionButton({required this.title, required this.onPressed});

  factory SheetActionButton.cancel() {
    return SheetActionButton(title: Translate.s.cancel, onPressed: () => GetIt.instance<AppRouter>().pop());
  }
}

class ScaffoldSheetWidget extends StatefulWidget {
  final String errorTitle;

  const ScaffoldSheetWidget({super.key, required this.errorTitle});

  @override
  State<ScaffoldSheetWidget> createState() => _ScaffoldSheetWidgetState();
}

class _ScaffoldSheetWidgetState extends State<ScaffoldSheetWidget> {
  @override
  Widget build(BuildContext context) {
    return BottomSheet(
        elevation: 2,
        backgroundColor: context.colors.white,
        enableDrag: false,
        onClosing: () {},
        builder: (context) {
          return SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 70,
                  height: 4,
                  margin: EdgeInsets.only(top: 10.h),
                  decoration: const BoxDecoration(color: Color(0xffD9D9D9), borderRadius: BorderRadius.all(Radius.circular(10))),
                ),
                Gaps.vGap20,
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      Res.errorLogo,
                      height: 55.w,
                      width: 55.w,
                    ),
                    Gaps.vGap20,
                    SizedBox(
                      width: 300.w,
                      child: Text(
                        widget.errorTitle,
                        style: AppTextStyle.s14_w800(
                          color: context.colors.textColor,
                        ).copyWith(height: 1.5),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                Gaps.vGap20,
              ],
            ),
          );
        });
  }
}

class ForceUpdateSheet extends StatelessWidget {
  const ForceUpdateSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomSheet(
        elevation: 2,
        backgroundColor: context.colors.white,
        enableDrag: false,
        onClosing: () {},
        builder: (context) {
          return SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15).r,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 70,
                    height: 4,
                    decoration: const BoxDecoration(color: Color(0xffD9D9D9), borderRadius: BorderRadius.all(Radius.circular(10))),
                  ),
                  Gaps.vGap20,
                  Image.asset(
                    Res.forceUpdate,
                    height: 80.w,
                    width: 75.w,
                  ),
                  Gaps.vGap12,
                  Text(
                    Translate.s.newUpdate,
                    style: AppTextStyle.s20_w600(color: context.colors.primary).copyWith(height: 1.5),
                    textAlign: TextAlign.center,
                  ),
                  Gaps.vGap12,
                  Text(
                    Translate.s.newUpdateDesc,
                    style: AppTextStyle.s16_w500(color: context.colors.textColor).copyWith(height: 1.5),
                  ),
                  Gaps.vGap12,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: AppTextButton.maxPrimary(text: Translate.s.update, onPressed: () => getIt<Utilities>().redirectToStore()),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
