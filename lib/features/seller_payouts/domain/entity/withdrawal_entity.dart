class WithdrawalEntity {
  final String id;
  final double amount;
  final DateTime requestedAt;
  final String status;

  const WithdrawalEntity({
    required this.id,
    required this.amount,
    required this.requestedAt,
    required this.status,
  });
}
