import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/enums/sort_option.dart';

class SortCubit extends GenericBloc<SortOption> {
  SortCubit() : super(SortOption.relevant);
}
