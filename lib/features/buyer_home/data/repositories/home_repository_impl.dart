import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/buyer_home/data/data_source/home_remote_data_source.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/home_entity.dart';
import 'package:flutter_tdd/features/buyer_home/domain/repositories/home_repository.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _dataSource;

  HomeRepositoryImpl(this._dataSource);

  @override
  Future<MyResult<HomeEntity>> getHome() => _dataSource.getHome();

  @override
  Future<MyResult<bool>> addToCart(String productId, int qty) =>
      _dataSource.addToCart(productId, qty);

  @override
  Future<MyResult<bool>> toggleFavorite(String productId) =>
      _dataSource.toggleFavorite(productId);
}
