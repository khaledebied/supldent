import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/catalog/domain/repositories/catalog_repository.dart';

@injectable
class GetSuggestionsUseCase extends UseCase<MyResult<List<String>>, String> {
  final CatalogRepository _repository;

  GetSuggestionsUseCase(this._repository);

  @override
  Future<MyResult<List<String>>> call(String query) =>
      _repository.getSuggestions(query);
}
