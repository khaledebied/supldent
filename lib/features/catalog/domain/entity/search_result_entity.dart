import 'products_page_entity.dart';

enum SearchStatus { idle, suggesting, results, empty }

class SearchResultEntity {
  final SearchStatus status;
  final String query;
  final List<String> suggestions;
  final ProductsPageEntity? productsPage;

  const SearchResultEntity({
    required this.status,
    this.query = '',
    this.suggestions = const [],
    this.productsPage,
  });

  static const SearchResultEntity initial =
      SearchResultEntity(status: SearchStatus.idle);

  bool get isIdle => status == SearchStatus.idle;
  bool get isSuggesting => status == SearchStatus.suggesting;
  bool get isResults => status == SearchStatus.results;
  bool get isEmpty => status == SearchStatus.empty;
}
