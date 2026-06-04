import 'package:dio/dio.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:injectable/injectable.dart';

import '../../data/data_source/splash_remote_data_source.dart';

@injectable
class ValidateSessionUseCase {
  const ValidateSessionUseCase(this._dataSource);

  final SplashRemoteDataSource _dataSource;

  Future<MyResult<Response>> call() => _dataSource.validateSession();
}
