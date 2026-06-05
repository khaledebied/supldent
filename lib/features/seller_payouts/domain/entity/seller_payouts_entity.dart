import 'package:flutter_tdd/features/seller_payouts/domain/entity/bank_account_entity.dart';

class SellerPayoutsEntity {
  final double availableBalance;
  final double pendingBalance;
  final double totalWithdrawn;
  final BankAccountEntity? bankAccount;

  const SellerPayoutsEntity({
    required this.availableBalance,
    required this.pendingBalance,
    required this.totalWithdrawn,
    this.bankAccount,
  });

  SellerPayoutsEntity copyWith({double? availableBalance}) {
    return SellerPayoutsEntity(
      availableBalance: availableBalance ?? this.availableBalance,
      pendingBalance: pendingBalance,
      totalWithdrawn: totalWithdrawn,
      bankAccount: bankAccount,
    );
  }
}
