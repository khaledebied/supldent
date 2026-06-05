part of 'seller_payouts_page_imports.dart';

class SellerPayoutsPageController {
  late final PayoutsBloc payoutsBloc;
  late final TransactionListBloc transactionBloc;
  final transactionFilterCubit =
      GenericBloc<TransactionType>(TransactionType.all);
  final withdrawAmountCubit = GenericBloc<String>('');

  final amountController = TextEditingController();

  void init() {
    payoutsBloc = getIt<PayoutsBloc>();
    transactionBloc = getIt<TransactionListBloc>();
    payoutsBloc.loadPayouts();
    transactionBloc.loadTransactions();
  }

  void onFilterChanged(TransactionType filter) {
    transactionFilterCubit.onUpdateData(filter);
    transactionBloc.loadTransactions(filter: filter, refresh: true);
  }

  bool get canWithdraw {
    final amount = double.tryParse(amountController.text) ?? 0;
    final available = payoutsBloc.data?.availableBalance ?? 0;
    final hasBankAccount = payoutsBloc.data?.bankAccount != null;
    return amount >= 500 && amount <= available && hasBankAccount;
  }

  Future<void> onRequestWithdrawal() async {
    final amount = double.tryParse(amountController.text);
    if (amount == null) return;
    final success = await payoutsBloc.requestWithdrawal(amount);
    if (success) {
      amountController.clear();
      transactionBloc.loadTransactions(refresh: true);
    }
  }

  void dispose() {
    payoutsBloc.close();
    transactionBloc.close();
    transactionFilterCubit.close();
    withdrawAmountCubit.close();
    amountController.dispose();
  }
}
