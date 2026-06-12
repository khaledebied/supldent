import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/filter_entity.dart';

class FilterCubit extends GenericBloc<FilterEntity> {
  FilterCubit() : super(FilterEntity.empty);
}
