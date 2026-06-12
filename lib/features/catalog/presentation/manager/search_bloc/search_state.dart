import 'package:flutter_tdd/features/catalog/domain/entity/search_result_entity.dart';

class SearchState {
  final bool isLoading;
  final SearchResultEntity result;

  const SearchState({
    this.isLoading = false,
    this.result = SearchResultEntity.initial,
  });

  static const SearchState initial = SearchState();

  SearchState copyWith({bool? isLoading, SearchResultEntity? result}) =>
      SearchState(
        isLoading: isLoading ?? this.isLoading,
        result: result ?? this.result,
      );
}
