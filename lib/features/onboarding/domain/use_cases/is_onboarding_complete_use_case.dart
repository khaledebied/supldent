import 'package:flutter_tdd/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:injectable/injectable.dart';

@injectable
class IsOnboardingCompleteUseCase {
  const IsOnboardingCompleteUseCase(this._dataSource);

  final OnboardingLocalDataSource _dataSource;

  Future<bool> call() => _dataSource.isOnboardingComplete();
}
