import 'package:flutter_tdd/features/buyer_home/domain/entity/home_entity.dart';

class HomeState {
  final bool isLoading;
  final bool hasError;
  final HomeEntity? data;

  const HomeState({
    this.isLoading = false,
    this.hasError = false,
    this.data,
  });

  static const HomeState loading = HomeState(isLoading: true);
  static const HomeState error = HomeState(hasError: true);

  HomeState copyWith({bool? isLoading, bool? hasError, HomeEntity? data}) =>
      HomeState(
        isLoading: isLoading ?? this.isLoading,
        hasError: hasError ?? this.hasError,
        data: data ?? this.data,
      );
}
