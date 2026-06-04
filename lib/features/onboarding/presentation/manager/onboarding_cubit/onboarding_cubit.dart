import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/features/onboarding/domain/use_cases/save_onboarding_complete_use_case.dart';
import 'package:injectable/injectable.dart';

import 'onboarding_state.dart';

@injectable
class OnboardingCubit extends GenericBloc<OnboardingState> {
  OnboardingCubit(this._saveOnboardingCompleteUseCase)
      : super(const OnboardingState(currentPage: 0, completed: false));

  final SaveOnboardingCompleteUseCase _saveOnboardingCompleteUseCase;

  void goToPage(int page) {
    onUpdateData(state.data.copyWith(currentPage: page));
  }

  Future<void> completeOnboarding() async {
    await _saveOnboardingCompleteUseCase();
    onUpdateData(state.data.copyWith(completed: true));
  }
}
