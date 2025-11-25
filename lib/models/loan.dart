class Loan {
  final double amount;
  final String status; // pending, approved, rejected, paid
  final DateTime date;
  final double interest;

  Loan({
    required this.amount,
    required this.status,
    required this.date,
    required this.interest,
  });

  Map<String, dynamic> toMap() => {
    'amount': amount,
    'status': status,
    'date': date.toIso8601String(),
    'interest': interest,
  };

  factory Loan.fromMap(Map<String, dynamic> map) => Loan(
    amount: map['amount'],
    status: map['status'],
    date: DateTime.parse(map['date']),
    interest: map['interest'],
  );
}
