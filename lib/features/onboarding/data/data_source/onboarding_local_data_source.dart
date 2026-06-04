import 'package:flutter_tdd/core/helpers/storage_helper.dart';
import 'package:injectable/injectable.dart';

abstract class OnboardingLocalDataSource {
  Future<bool> isOnboardingComplete();
  Future<void> saveOnboardingComplete();
}

@LazySingleton(as: OnboardingLocalDataSource)
class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  const OnboardingLocalDataSourceImpl();

  @override
  Future<bool> isOnboardingComplete() => StorageHelper.instance.getOnboardingComplete();

  @override
  Future<void> saveOnboardingComplete() => StorageHelper.instance.saveOnboardingComplete();
}
