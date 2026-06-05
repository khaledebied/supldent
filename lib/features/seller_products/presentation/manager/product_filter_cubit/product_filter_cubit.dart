import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';

class ProductFilterCubit extends GenericBloc<ProductStatusFilter> {
  ProductFilterCubit() : super(ProductStatusFilter.all);
}
