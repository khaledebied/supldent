import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';

/// Handles Google / Apple sign-in flow.
///
/// Emits [BaseState.loading] while the sign-in handshake is in progress,
/// [BaseState.success] on completion, or [BaseState.failure] on error.
///
/// TODO: inject GoogleSignIn / SignInWithApple services and replace the
/// simulated delay with real SDK calls.
@injectable
class LoginCubit extends BaseBloc<void> {
  Future<void> signInWithGoogle() async {
    loadingState();
    // TODO: replace with google_sign_in SDK call
    await Future.delayed(const Duration(milliseconds: 900));
    successState();
  }

  Future<void> signInWithApple() async {
    loadingState();
    // TODO: replace with sign_in_with_apple SDK call
    await Future.delayed(const Duration(milliseconds: 900));
    successState();
  }
}
