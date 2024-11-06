// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i14;
import 'package:flutter/material.dart' as _i15;
import 'package:flutter_tdd/features/auth/presentation/pages/enter_phone/enter_phone_imports.dart'
    as _i1;
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/forget_password_imports.dart'
    as _i2;
import 'package:flutter_tdd/features/auth/presentation/pages/nafath/nafath_imports.dart'
    as _i4;
import 'package:flutter_tdd/features/auth/presentation/pages/onboarding/onboarding_imports.dart'
    as _i5;
import 'package:flutter_tdd/features/auth/presentation/pages/otp/otp_imports.dart'
    as _i6;
import 'package:flutter_tdd/features/auth/presentation/pages/pin_code_login/pin_code_login_imports.dart'
    as _i7;
import 'package:flutter_tdd/features/auth/presentation/pages/pin_code_register/pin_code_register_imports.dart'
    as _i8;
import 'package:flutter_tdd/features/auth/presentation/pages/register/register_imports.dart'
    as _i11;
import 'package:flutter_tdd/features/auth/presentation/pages/splash/splash_imports.dart'
    as _i12;
import 'package:flutter_tdd/features/general/presentation/pages/terms/terms_imports.dart'
    as _i13;
import 'package:flutter_tdd/features/home/presentation/pages/home/home_imports.dart'
    as _i3;
import 'package:flutter_tdd/features/profile/presentation/pages/profile/profile_imports.dart'
    as _i9;
import 'package:flutter_tdd/features/profile/presentation/pages/profile_details/profile_details_imports.dart'
    as _i10;

abstract class $AppRouter extends _i14.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i14.PageFactory> pagesMap = {
    EnterPhoneRoute.name: (routeData) {
      final args = routeData.argsAs<EnterPhoneRouteArgs>(
          orElse: () => const EnterPhoneRouteArgs());
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.EnterPhone(
          key: args.key,
          isWaitingList: args.isWaitingList,
          isForceUpdate: args.isForceUpdate,
        ),
      );
    },
    ForgetPasswordRoute.name: (routeData) {
      final args = routeData.argsAs<ForgetPasswordRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.ForgetPassword(
          key: args.key,
          phone: args.phone,
        ),
      );
    },
    HomeRoute.name: (routeData) {
      final args = routeData.argsAs<HomeRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i3.Home(
          key: args.key,
          index: args.index,
        ),
      );
    },
    NafathRoute.name: (routeData) {
      final args = routeData.argsAs<NafathRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i4.Nafath(
          key: args.key,
          phone: args.phone,
          code: args.code,
          isPolitician: args.isPolitician,
        ),
      );
    },
    OnboardingRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.Onboarding(),
      );
    },
    OtpRoute.name: (routeData) {
      final args = routeData.argsAs<OtpRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i6.Otp(
          key: args.key,
          phone: args.phone,
          fromLogin: args.fromLogin,
        ),
      );
    },
    PinCodeLoginRoute.name: (routeData) {
      final args = routeData.argsAs<PinCodeLoginRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i7.PinCodeLogin(
          key: args.key,
          phone: args.phone,
        ),
      );
    },
    PinCodeRegisterRoute.name: (routeData) {
      final args = routeData.argsAs<PinCodeRegisterRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i8.PinCodeRegister(
          key: args.key,
          phone: args.phone,
          isPolitician: args.isPolitician,
          fromRegister: args.fromRegister,
        ),
      );
    },
    ProfileRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i9.Profile(),
      );
    },
    ProfileDetailsRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i10.ProfileDetails(),
      );
    },
    RegisterRoute.name: (routeData) {
      final args = routeData.argsAs<RegisterRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i11.Register(
          key: args.key,
          phone: args.phone,
        ),
      );
    },
    Splash.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i12.Splash(),
      );
    },
    Terms.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i13.Terms(),
      );
    },
  };
}

/// generated route for
/// [_i1.EnterPhone]
class EnterPhoneRoute extends _i14.PageRouteInfo<EnterPhoneRouteArgs> {
  EnterPhoneRoute({
    _i15.Key? key,
    bool? isWaitingList = false,
    bool? isForceUpdate = false,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          EnterPhoneRoute.name,
          args: EnterPhoneRouteArgs(
            key: key,
            isWaitingList: isWaitingList,
            isForceUpdate: isForceUpdate,
          ),
          initialChildren: children,
        );

  static const String name = 'EnterPhoneRoute';

  static const _i14.PageInfo<EnterPhoneRouteArgs> page =
      _i14.PageInfo<EnterPhoneRouteArgs>(name);
}

class EnterPhoneRouteArgs {
  const EnterPhoneRouteArgs({
    this.key,
    this.isWaitingList = false,
    this.isForceUpdate = false,
  });

  final _i15.Key? key;

  final bool? isWaitingList;

  final bool? isForceUpdate;

  @override
  String toString() {
    return 'EnterPhoneRouteArgs{key: $key, isWaitingList: $isWaitingList, isForceUpdate: $isForceUpdate}';
  }
}

/// generated route for
/// [_i2.ForgetPassword]
class ForgetPasswordRoute extends _i14.PageRouteInfo<ForgetPasswordRouteArgs> {
  ForgetPasswordRoute({
    _i15.Key? key,
    required String phone,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          ForgetPasswordRoute.name,
          args: ForgetPasswordRouteArgs(
            key: key,
            phone: phone,
          ),
          initialChildren: children,
        );

  static const String name = 'ForgetPasswordRoute';

  static const _i14.PageInfo<ForgetPasswordRouteArgs> page =
      _i14.PageInfo<ForgetPasswordRouteArgs>(name);
}

class ForgetPasswordRouteArgs {
  const ForgetPasswordRouteArgs({
    this.key,
    required this.phone,
  });

  final _i15.Key? key;

  final String phone;

  @override
  String toString() {
    return 'ForgetPasswordRouteArgs{key: $key, phone: $phone}';
  }
}

/// generated route for
/// [_i3.Home]
class HomeRoute extends _i14.PageRouteInfo<HomeRouteArgs> {
  HomeRoute({
    _i15.Key? key,
    required int index,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          HomeRoute.name,
          args: HomeRouteArgs(
            key: key,
            index: index,
          ),
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const _i14.PageInfo<HomeRouteArgs> page =
      _i14.PageInfo<HomeRouteArgs>(name);
}

class HomeRouteArgs {
  const HomeRouteArgs({
    this.key,
    required this.index,
  });

  final _i15.Key? key;

  final int index;

  @override
  String toString() {
    return 'HomeRouteArgs{key: $key, index: $index}';
  }
}

/// generated route for
/// [_i4.Nafath]
class NafathRoute extends _i14.PageRouteInfo<NafathRouteArgs> {
  NafathRoute({
    _i15.Key? key,
    required String phone,
    required String code,
    required bool isPolitician,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          NafathRoute.name,
          args: NafathRouteArgs(
            key: key,
            phone: phone,
            code: code,
            isPolitician: isPolitician,
          ),
          initialChildren: children,
        );

  static const String name = 'NafathRoute';

  static const _i14.PageInfo<NafathRouteArgs> page =
      _i14.PageInfo<NafathRouteArgs>(name);
}

class NafathRouteArgs {
  const NafathRouteArgs({
    this.key,
    required this.phone,
    required this.code,
    required this.isPolitician,
  });

  final _i15.Key? key;

  final String phone;

  final String code;

  final bool isPolitician;

  @override
  String toString() {
    return 'NafathRouteArgs{key: $key, phone: $phone, code: $code, isPolitician: $isPolitician}';
  }
}

/// generated route for
/// [_i5.Onboarding]
class OnboardingRoute extends _i14.PageRouteInfo<void> {
  const OnboardingRoute({List<_i14.PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i6.Otp]
class OtpRoute extends _i14.PageRouteInfo<OtpRouteArgs> {
  OtpRoute({
    _i15.Key? key,
    required String phone,
    required bool fromLogin,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          OtpRoute.name,
          args: OtpRouteArgs(
            key: key,
            phone: phone,
            fromLogin: fromLogin,
          ),
          initialChildren: children,
        );

  static const String name = 'OtpRoute';

  static const _i14.PageInfo<OtpRouteArgs> page =
      _i14.PageInfo<OtpRouteArgs>(name);
}

class OtpRouteArgs {
  const OtpRouteArgs({
    this.key,
    required this.phone,
    required this.fromLogin,
  });

  final _i15.Key? key;

  final String phone;

  final bool fromLogin;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, phone: $phone, fromLogin: $fromLogin}';
  }
}

/// generated route for
/// [_i7.PinCodeLogin]
class PinCodeLoginRoute extends _i14.PageRouteInfo<PinCodeLoginRouteArgs> {
  PinCodeLoginRoute({
    _i15.Key? key,
    required String phone,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          PinCodeLoginRoute.name,
          args: PinCodeLoginRouteArgs(
            key: key,
            phone: phone,
          ),
          initialChildren: children,
        );

  static const String name = 'PinCodeLoginRoute';

  static const _i14.PageInfo<PinCodeLoginRouteArgs> page =
      _i14.PageInfo<PinCodeLoginRouteArgs>(name);
}

class PinCodeLoginRouteArgs {
  const PinCodeLoginRouteArgs({
    this.key,
    required this.phone,
  });

  final _i15.Key? key;

  final String phone;

  @override
  String toString() {
    return 'PinCodeLoginRouteArgs{key: $key, phone: $phone}';
  }
}

/// generated route for
/// [_i8.PinCodeRegister]
class PinCodeRegisterRoute
    extends _i14.PageRouteInfo<PinCodeRegisterRouteArgs> {
  PinCodeRegisterRoute({
    _i15.Key? key,
    required String phone,
    required bool isPolitician,
    required bool fromRegister,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          PinCodeRegisterRoute.name,
          args: PinCodeRegisterRouteArgs(
            key: key,
            phone: phone,
            isPolitician: isPolitician,
            fromRegister: fromRegister,
          ),
          initialChildren: children,
        );

  static const String name = 'PinCodeRegisterRoute';

  static const _i14.PageInfo<PinCodeRegisterRouteArgs> page =
      _i14.PageInfo<PinCodeRegisterRouteArgs>(name);
}

class PinCodeRegisterRouteArgs {
  const PinCodeRegisterRouteArgs({
    this.key,
    required this.phone,
    required this.isPolitician,
    required this.fromRegister,
  });

  final _i15.Key? key;

  final String phone;

  final bool isPolitician;

  final bool fromRegister;

  @override
  String toString() {
    return 'PinCodeRegisterRouteArgs{key: $key, phone: $phone, isPolitician: $isPolitician, fromRegister: $fromRegister}';
  }
}

/// generated route for
/// [_i9.Profile]
class ProfileRoute extends _i14.PageRouteInfo<void> {
  const ProfileRoute({List<_i14.PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i10.ProfileDetails]
class ProfileDetailsRoute extends _i14.PageRouteInfo<void> {
  const ProfileDetailsRoute({List<_i14.PageRouteInfo>? children})
      : super(
          ProfileDetailsRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileDetailsRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i11.Register]
class RegisterRoute extends _i14.PageRouteInfo<RegisterRouteArgs> {
  RegisterRoute({
    _i15.Key? key,
    required String phone,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          RegisterRoute.name,
          args: RegisterRouteArgs(
            key: key,
            phone: phone,
          ),
          initialChildren: children,
        );

  static const String name = 'RegisterRoute';

  static const _i14.PageInfo<RegisterRouteArgs> page =
      _i14.PageInfo<RegisterRouteArgs>(name);
}

class RegisterRouteArgs {
  const RegisterRouteArgs({
    this.key,
    required this.phone,
  });

  final _i15.Key? key;

  final String phone;

  @override
  String toString() {
    return 'RegisterRouteArgs{key: $key, phone: $phone}';
  }
}

/// generated route for
/// [_i12.Splash]
class Splash extends _i14.PageRouteInfo<void> {
  const Splash({List<_i14.PageRouteInfo>? children})
      : super(
          Splash.name,
          initialChildren: children,
        );

  static const String name = 'Splash';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i13.Terms]
class Terms extends _i14.PageRouteInfo<void> {
  const Terms({List<_i14.PageRouteInfo>? children})
      : super(
          Terms.name,
          initialChildren: children,
        );

  static const String name = 'Terms';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}
