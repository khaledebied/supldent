class BankAccountEntity {
  final String id;
  final String bankName;
  final String maskedAccountNumber;

  const BankAccountEntity({
    required this.id,
    required this.bankName,
    required this.maskedAccountNumber,
  });
}
