import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:injectable/injectable.dart';

import 'role_selection_state.dart';

@injectable
class RoleSelectionCubit extends GenericBloc<UserRole?> {
  RoleSelectionCubit() : super(null);

  void selectRole(UserRole role) {
    onUpdateData(role);
  }
}
