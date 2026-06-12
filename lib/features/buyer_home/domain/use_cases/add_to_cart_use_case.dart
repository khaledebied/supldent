import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/buyer_home/domain/repositories/home_repository.dart';

class AddToCartParams {
  final String productId;
  final int qty;
  AddToCartParams({required this.productId, this.qty = 1});
}

@injectable
class AddToCartUseCase extends UseCase<MyResult<bool>, AddToCartParams> {
  final HomeRepository _repository;

  AddToCartUseCase(this._repository);

  @override
  Future<MyResult<bool>> call(AddToCartParams params) {
    return _repository.addToCart(params.productId, params.qty);
  }
}
