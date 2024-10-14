import 'package:flutter_tdd/core/constants/app_constants.dart';
import 'package:injectable/injectable.dart';

import '../../../helpers/global_state.dart';

@lazySingleton
class DioHeader {
  Map<String, String> call({bool isMultiPart = false}) {
    String? token = GlobalState.instance.get(ApplicationConstants.keyToken);
    return {
      "Accept": isMultiPart ? "text/plain" : "*/*",
      "Content-Type": isMultiPart ? "multipart/form-data;" : "application/json",
      'Authorization': '${ApplicationConstants.headerBearer} $token',
    };
  }
}
