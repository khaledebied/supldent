import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'search_state.dart';

class SearchBloc extends GenericBloc<SearchState> {
  SearchBloc() : super(SearchState.initial);
}
