import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';

class BannerState {
  final int currentIndex;
  final bool isAutoScrolling;

  const BannerState({
    required this.currentIndex,
    required this.isAutoScrolling,
  });

  BannerState copyWith({int? currentIndex, bool? isAutoScrolling}) =>
      BannerState(
        currentIndex: currentIndex ?? this.currentIndex,
        isAutoScrolling: isAutoScrolling ?? this.isAutoScrolling,
      );
}

class BannerCubit extends GenericBloc<BannerState> {
  BannerCubit()
      : super(const BannerState(currentIndex: 0, isAutoScrolling: false));
}
