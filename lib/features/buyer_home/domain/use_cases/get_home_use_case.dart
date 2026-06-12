import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/home_entity.dart';
import 'package:flutter_tdd/features/buyer_home/domain/repositories/home_repository.dart';

@injectable
class GetHomeUseCase extends UseCase<MyResult<HomeEntity>, NoParams> {
  final HomeRepository _repository;

  GetHomeUseCase(this._repository);

  @override
  Future<MyResult<HomeEntity>> call(NoParams params) {
    return _repository.getHome();
  }
}
