import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/home_entity.dart';

abstract class HomeRemoteDataSource {
  Future<MyResult<HomeEntity>> getHome();
  Future<MyResult<bool>> addToCart(String productId, int qty);
  Future<MyResult<bool>> toggleFavorite(String productId);
}
