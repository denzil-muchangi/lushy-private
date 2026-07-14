import '../../data/models/transaction_model.dart';

abstract class TransactionRepository {
  Future<void> recordTransaction(TransactionModel transaction);
  Stream<List<TransactionModel>> getTransactions(String uid);
}
