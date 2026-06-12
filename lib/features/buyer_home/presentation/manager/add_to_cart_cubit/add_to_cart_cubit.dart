import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/enums/cart_button_state.dart';

export 'package:flutter_tdd/core/enums/cart_button_state.dart';

class AddToCartCubit extends GenericBloc<Map<String, CartButtonState>> {
  AddToCartCubit() : super(const {});
}
