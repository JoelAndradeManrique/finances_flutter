import '../models/loan.dart';
import 'storage_service.dart';

class LoanService {
  final StorageService storage = StorageService();
  final String _loanKey = "current_loan";
  final String _historyKey = "loan_history";

  Future<Loan?> getCurrentLoan() async {
    final data = await storage.loadData(_loanKey);
    if (data == null) return null;
    return Loan.fromMap(data);
  }

  Future<void> requestLoan(double amount) async {
    // reglas de aprobación
    String status = "approved";

    if (amount > 5000) status = "rejected";

    final loan = Loan(
      amount: amount,
      status: status,
      date: DateTime.now(),
      interest: amount * 0.10,
    );

    await storage.saveData(_loanKey, loan.toMap());

    // Guardarlo en historial
    final history = await getHistory();
    history.add(loan);
    await storage.saveData(_historyKey, history.map((e) => e.toMap()).toList());
  }

  Future<List<Loan>> getHistory() async {
    final data = await storage.loadData(_historyKey);
    if (data == null) return [];
    return (data as List).map((e) => Loan.fromMap(e)).toList();
  }

  Future<void> payLoan() async {
    final loan = await getCurrentLoan();
    if (loan == null) return;

    final paidLoan = Loan(
      amount: loan.amount,
      status: "paid",
      date: DateTime.now(),
      interest: loan.interest,
    );

    // guardar como historial
    final history = await getHistory();
    history.add(paidLoan);
    await storage.saveData(_historyKey, history.map((e) => e.toMap()).toList());

    // eliminar préstamo activo
    await storage.remove(_loanKey);
  }
}
