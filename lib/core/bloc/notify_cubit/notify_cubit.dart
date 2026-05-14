import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'notify_state.dart';

class NotifyCubit extends Cubit<NotifyState> {
  NotifyCubit() : super(const NotifyInitial());

  onUpdateNotifyData(int count){
    emit(NotifyUpdateState(count: count,changed: !state.changed));
  }
}
