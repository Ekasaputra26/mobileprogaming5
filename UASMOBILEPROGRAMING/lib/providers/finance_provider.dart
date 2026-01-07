import 'package:flutter/material.dart';
import '../core/database_helper.dart';
import '../models/transaction_model.dart';

class FinanceProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];
  List<TransactionModel> get transactions => _transactions;

  double get totalIncome => _transactions.where((t) => !t.isExpense).fold(0, (sum, item) => sum + item.amount);
  double get totalExpense => _transactions.where((t) => t.isExpense).fold(0, (sum, item) => sum + item.amount);
  double get totalBalance => totalIncome - totalExpense;

  String get topExpenseCategory {
    var expenses = _transactions.where((t) => t.isExpense);
    if (expenses.isEmpty) return "-";
    Map<String, double> categoryMap = {};
    for (var tx in expenses) {
      categoryMap[tx.category] = (categoryMap[tx.category] ?? 0) + tx.amount;
    }
    return categoryMap.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }

  void loadTransactions() {
    _transactions = DatabaseHelper.getAllTransactions();
    _transactions.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  Future<void> addTransaction(TransactionModel tx) async {
    await DatabaseHelper.addTransaction(tx);
    loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    await DatabaseHelper.deleteTransaction(id);
    loadTransactions();
  }
}