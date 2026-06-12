import 'package:flutter_tdd/core/enums/sort_option.dart';
import 'filter_entity.dart';

class CatalogParamsEntity {
  final String? categoryId;
  final FilterEntity filter;
  final SortOption sort;
  final String? cursor;
  final String? query;

  const CatalogParamsEntity({
    this.categoryId,
    this.filter = FilterEntity.empty,
    this.sort = SortOption.newest,
    this.cursor,
    this.query,
  });

  CatalogParamsEntity copyWith({
    String? categoryId,
    FilterEntity? filter,
    SortOption? sort,
    String? cursor,
    String? query,
  }) =>
      CatalogParamsEntity(
        categoryId: categoryId ?? this.categoryId,
        filter: filter ?? this.filter,
        sort: sort ?? this.sort,
        cursor: cursor ?? this.cursor,
        query: query ?? this.query,
      );

  Map<String, dynamic> toQueryMap() => {
        if (categoryId != null) 'category': categoryId,
        'sort': sort.apiValue,
        if (cursor != null) 'cursor': cursor,
        if (query != null) 'q': query,
        ...filter.toQueryMap(),
      };
}
