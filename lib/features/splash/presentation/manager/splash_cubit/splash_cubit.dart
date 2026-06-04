import 'package:bloc/bloc.dart';
import 'package:flutter_tdd/core/errors/timeout_error.dart';
import 'package:flutter_tdd/core/helpers/storage_helper.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/onboarding/domain/use_cases/is_onboarding_complete_use_case.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/use_cases/validate_session_use_case.dart';

part 'splash_state.dart';

@injectable
class SplashCubit extends Cubit<SplashStatus> {
  SplashCubit(this._validateSessionUseCase, this._isOnboardingCompleteUseCase)
      : super(SplashStatus.initial);

  final ValidateSessionUseCase _validateSessionUseCase;
  final IsOnboardingCompleteUseCase _isOnboardingCompleteUseCase;

  Future<void> initialize() async {
    emit(SplashStatus.loading);
    final start = DateTime.now();

    try {
      final status = await _computeStatus();
      await _pad(start, const Duration(seconds: 2));
      if (!isClosed) emit(status);
    } catch (_) {
      await _pad(start, const Duration(seconds: 2));
      if (!isClosed) emit(SplashStatus.navigateToOnboarding);
    }
  }

  Future<SplashStatus> _computeStatus() async {
    final token = await StorageHelper.instance.getToken();
    if (token == null || token.isEmpty) {
      final onboardingDone = await _isOnboardingCompleteUseCase();
      return onboardingDone
          ? SplashStatus.navigateToRoleSelection
          : SplashStatus.navigateToOnboarding;
    }

    final result = await _validateSessionUseCase()
        .timeout(const Duration(seconds: 5), onTimeout: () => MyResult.isError(TimeoutError()));

    if (result.isError) return SplashStatus.navigateToOnboarding;

    final response = result.data;
    if (_hasMaintenance(response?.data)) return SplashStatus.maintenance;

    final role = await StorageHelper.instance.getUserRole();
    final sellerStatus = await StorageHelper.instance.getSellerStatus();

    if (role == 'seller') {
      return sellerStatus == 'approved'
          ? SplashStatus.navigateToSellerDashboard
          : SplashStatus.navigateToSellerPending;
    }
    return SplashStatus.navigateToHome;
  }

  bool _hasMaintenance(dynamic data) {
    try {
      return data is Map && data['maintenance'] == true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _pad(DateTime start, Duration min) async {
    final elapsed = DateTime.now().difference(start);
    if (elapsed < min) await Future.delayed(min - elapsed);
  }
}
