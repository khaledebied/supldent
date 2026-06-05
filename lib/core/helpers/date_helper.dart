import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:intl/intl.dart';

class DateHelper {


  static String getFormattedDate(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy').format(dateTime);
  }

  static String getFormattedTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  static String getFormattedDateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }

  static void iosDatePicker(
      BuildContext context, Function(DateTime? date) onConfirm, String title,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext builder) {
        return cupertinoDatePicker(context, onConfirm, title);
      },
    );
  }

  static Widget cupertinoDatePicker(
      BuildContext context, Function(DateTime? date) onConfirm, String title) {
    DateTime maxDate = DateTime(2050, 12, 31);
    DateTime _date = DateTime.now();
    return
      Container(
      height: 370,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(20).r,
          topRight: const Radius.circular(20).r,
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Align(
                alignment: Alignment.topRight,
                child: Icon(
                  Icons.clear,
                  color: context.colors.textColor,
                )),
          ),
          Text(
            "تاريخ الانتهاء",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap20,
          Expanded(
            child: CupertinoDatePicker(

              maximumDate: maxDate,
              minimumDate:  DateTime.now(),
              initialDateTime: DateTime.now(),
              onDateTimeChanged: (DateTime newDateTime) {
                _date = newDateTime;
              },

              mode: CupertinoDatePickerMode.date,
            ),
          ),
          AppTextButton.maxPrimary(
              text: "تحديد",
              onPressed: () {
                onConfirm(_date);
                Navigator.pop(context);
              })
        ],
      ),
    );
  }
}
