import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';

/// Handles profile-completion form submission.
///
/// Emits [BaseState.loading] while the API call is in progress,
/// [BaseState.success] on completion, or [BaseState.failure] on error.
///
/// TODO: inject an auth/profile repository and replace the simulated delay
/// with a real API call.
@injectable
class CompleteProfileCubit extends BaseBloc<void> {
  Future<void> submitProfile({
    required String fullName,
    required String phone,
    String? specialty,       // buyer only
    String? businessName,    // seller only
    String? licenseNumber,   // seller only
  }) async {
    loadingState();
    // TODO: call profile API
    await Future.delayed(const Duration(milliseconds: 1200));
    successState();
  }
}
