import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_model.freezed.dart';

@freezed
class DeviceModel with _$DeviceModel {
  factory DeviceModel({
    required Locale locale,
    required bool auth,
    required bool isBundle,
    required bool isTablet,
    required bool isSmallPhone,
    required bool isNetworkConnected,
    required bool isVPNConnected,
    required bool isDeviceRooted,
    required AdaptiveThemeMode themeMode,
  }) = _DeviceModel;
}
