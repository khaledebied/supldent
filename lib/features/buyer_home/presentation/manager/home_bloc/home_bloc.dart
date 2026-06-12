import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/home_bloc/home_state.dart';

class HomeBloc extends GenericBloc<HomeState> {
  HomeBloc() : super(HomeState.loading);
}
