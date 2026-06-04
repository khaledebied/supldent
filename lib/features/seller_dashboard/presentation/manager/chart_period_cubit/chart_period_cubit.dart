import 'package:flutter_tdd/core/enums/chart_period.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';

export 'package:flutter_tdd/core/enums/chart_period.dart';

@injectable
class ChartPeriodCubit extends GenericBloc<ChartPeriod> {
  ChartPeriodCubit() : super(ChartPeriod.week);

  void setPeriod(ChartPeriod period) => onUpdateData(period);
}
