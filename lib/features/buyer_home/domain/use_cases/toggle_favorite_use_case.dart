import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/buyer_home/domain/repositories/home_repository.dart';

@injectable
class ToggleFavoriteUseCase extends UseCase<MyResult<bool>, String> {
  final HomeRepository _repository;

  ToggleFavoriteUseCase(this._repository);

  @override
  Future<MyResult<bool>> call(String productId) {
    return _repository.toggleFavorite(productId);
  }
}
