import 'package:flutter_tdd/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveOnboardingCompleteUseCase {
  const SaveOnboardingCompleteUseCase(this._dataSource);

  final OnboardingLocalDataSource _dataSource;

  Future<void> call() => _dataSource.saveOnboardingComplete();
}
