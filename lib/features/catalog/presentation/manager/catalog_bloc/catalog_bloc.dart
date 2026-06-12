import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'catalog_state.dart';

class CatalogBloc extends GenericBloc<CatalogState> {
  CatalogBloc() : super(CatalogState.loading);
}
