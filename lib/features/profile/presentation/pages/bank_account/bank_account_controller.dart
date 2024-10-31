part of'bank_account_imports.dart';
class BankAccountController{

  BankAccountController() {
    bankAccountBloc.onUpdateData(lstBank);
  }

  final GenericBloc<List<BankAccountDomain>> bankAccountBloc = GenericBloc([]);
  final GenericBloc<bool> addAccountBloc = GenericBloc(false);

  List<BankAccountDomain> lstBank = [
    BankAccountDomain(
      accountName: "البنك الأهلي السعودي",
      accountNumber: "SA44365776546765566",
      accountImage: Res.bankOneIcon,
    ),
    BankAccountDomain(
      accountName: "مصرف الراجحي",
      accountNumber: "SA234567876543456765",
      accountImage: Res.bankTwoIcon,
    ),
  ];
}