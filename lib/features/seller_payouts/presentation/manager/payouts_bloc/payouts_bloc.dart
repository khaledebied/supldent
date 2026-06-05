import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/seller_payouts_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/use_cases/get_payouts_use_case.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/use_cases/request_withdrawal_use_case.dart';

@injectable
class PayoutsBloc extends BaseBloc<SellerPayoutsEntity> {
  final GetPayoutsUseCase _getPayouts;
  final RequestWithdrawalUseCase _requestWithdrawal;

  PayoutsBloc(this._getPayouts, this._requestWithdrawal);

  Future<void> loadPayouts() async {
    loadingState();
    final result = await _getPayouts();
    result.when(
      isSuccess: (entity) => successState(entity),
      isError: (error) => failedState(error, loadPayouts),
    );
  }

  Future<bool> requestWithdrawal(double amount) async {
    final bankAccountId = data?.bankAccount?.id;
    if (bankAccountId == null) {
      AppSnackBar.showWarningSnackBar(message: 'يرجى إضافة حساب بنكي أولاً');
      return false;
    }
    final result = await _requestWithdrawal(
      amount: amount,
      bankAccountId: bankAccountId,
    );
    return result.when(
      isSuccess: (_) {
        AppSnackBar.showSuccessSnackBar('تم إرسال طلب السحب بنجاح');
        loadPayouts();
        return true;
      },
      isError: (error) {
        AppSnackBar.showErrorSnackBar(error: error);
        return false;
      },
    );
  }
}
