import 'package:dio/dio.dart';
import 'package:flutter_tdd/core/http/dio_helper/actions/get.dart';
import 'package:flutter_tdd/core/http/models/request_body_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/http/generic_http/api_names.dart';

abstract class SplashRemoteDataSource {
  Future<MyResult<Response>> validateSession();
}

@LazySingleton(as: SplashRemoteDataSource)
class SplashRemoteDataSourceImpl implements SplashRemoteDataSource {
  const SplashRemoteDataSourceImpl(this._get);

  final Get _get;

  @override
  Future<MyResult<Response>> validateSession() {
    return _get(
      RequestBodyModel(
        url: ApiNames.validateSession,
        showLoader: false,
        errorFunc: (_) {},
      ),
    );
  }
}
