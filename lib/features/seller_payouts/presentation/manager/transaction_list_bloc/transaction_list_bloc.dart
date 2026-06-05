import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/enums/transaction_type.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/transaction_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/use_cases/get_transactions_use_case.dart';

@injectable
class TransactionListBloc extends BaseBloc<List<TransactionEntity>> {
  final GetTransactionsUseCase _getTransactions;

  String? _cursor;
  bool _hasMore = true;
  TransactionType _currentFilter = TransactionType.all;

  TransactionListBloc(this._getTransactions);

  Future<void> loadTransactions({
    TransactionType filter = TransactionType.all,
    bool refresh = false,
  }) async {
    _currentFilter = filter;
    if (refresh) {
      _cursor = null;
      _hasMore = true;
    }
    if (!_hasMore && !refresh) return;
    loadingState();
    final result = await _getTransactions(
      type: _currentFilter,
      cursor: _cursor,
    );
    result.when(
      isSuccess: (page) {
        if (page == null) return;
        final existing =
            (refresh ? <TransactionEntity>[] : data) ?? [];
        final merged = [...existing, ...page.transactions];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        successState(merged);
      },
      isError: (error) => failedState(
        error,
        () => loadTransactions(filter: _currentFilter, refresh: refresh),
      ),
    );
  }
}
