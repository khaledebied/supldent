import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:pinput/pinput.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../../../../../core/constants/gaps.dart';
import '../../../../../core/theme/text/app_text_style.dart';
import 'countdown_timer/countdown_timer.dart';

class CustomOtpWidget extends StatefulWidget {
  final String phoneNumber;
  final String lockOtpCodeReason;
  final String otpError;
  final int otpCountDown;
  final TextEditingController otpCodeInput;
  final ValueChanged<String> onOtpComplete;
  final Function() sendOtp;

  const CustomOtpWidget({
    super.key,
    required this.phoneNumber,
    required this.lockOtpCodeReason,
    required this.otpCountDown,
    required this.onOtpComplete,
    required this.sendOtp,
    required this.otpError,
    required this.otpCodeInput,
  });

  @override
  State<CustomOtpWidget> createState() => _CustomOtpWidgetState();
}

class _CustomOtpWidgetState extends State<CustomOtpWidget> {
  GenericBloc<int> countdownBloc = GenericBloc<int>(0);
  late CountdownTimer _countdownTimer;
  bool _isTimerRunning = false;

  @override
  void initState() {
    countdownBloc.onUpdateData(widget.otpCountDown);
    _startTimer(widget.otpCountDown);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<int>, GenericState<int>>(
      bloc: countdownBloc,
      builder: (context, state) {
        var countdown = state.data;
        return Column(
          children: [
            Directionality(
              textDirection: TextDirection.ltr,
              child: Pinput(
                controller: widget.otpCodeInput,
                androidSmsAutofillMethod:
                    AndroidSmsAutofillMethod.smsUserConsentApi,
                listenForMultipleSmsOnAndroid: true,
                autofillHints: const [
                  AutofillHints.oneTimeCode,
                ],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  // Allows only digits (0-9)
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                  // Restrict input to English digits
                ],
                defaultPinTheme: PinTheme(
                  width: 53,
                  height: 60,
                  textStyle:
                      AppTextStyle.s20_w600(color: context.colors.textColor),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                ),
                enabled: true,
                onChanged: (pin) {},
                onCompleted: (pin) => widget.onOtpComplete(pin),
              ),
            ),
            if(countdown != 0)Gaps.vGap32,
            if(countdown != 0)Text(
              formatTime(state.data),
              style:AppTextStyle.s16_w700(color: context.colors.secondary),
            ),
            if(countdown == 0)Gaps.vGap32,
            if(countdown == 0)GestureDetector(
              onTap: ()async{
                await widget.sendOtp();
                setCountDown = widget.otpCountDown;
                widget.otpCodeInput.clear();
              },
              child: Text(
                Translate.of(context).resendCode,
                textAlign: TextAlign.center,
                style: AppTextStyle.s13_w500(color: context.colors.secondary),
              ),
            )
          ],
        );
      },
    );
  }

  void _startTimer(int countdownSeconds) async {
    try {
      await SmsAutoFill().listenForCode();
      await SmsAutoFill().getAppSignature;
    } catch (e) {
      print(e.toString());
    }

    _countdownTimer = CountdownTimer(
      seconds: countdownSeconds,
      onTick: (seconds) {
        _isTimerRunning = true;
        countdownBloc.onUpdateData(seconds);
      },
      onFinished: () {
        _isTimerRunning = false;
        _countdownTimer.stop();
      },
    );

    SystemChannels.lifecycle.setMessageHandler((msg) {
      if (msg == AppLifecycleState.paused.toString()) {
        if (_isTimerRunning) {
          _countdownTimer.pause(countdownSeconds);
        }
      }

      if (msg == AppLifecycleState.resumed.toString()) {
        if (_isTimerRunning) {
          _countdownTimer.resume();
        }
      }
      return Future(() => null);
    });

    _isTimerRunning = true;
    _countdownTimer.start();
  }

  set setCountDown(int countdown) {
    stopTimer();
    _startTimer(countdown);
  }

  void stopTimer() {
    _countdownTimer.stop();
  }

  String formatTime(int seconds) {
    return '${(Duration(seconds: seconds))}'.split('.')[0].padLeft(8, '0');
  }
}
