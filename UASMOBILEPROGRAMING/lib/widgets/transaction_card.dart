import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/transaction_model.dart';
import '../providers/finance_provider.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel tx;
  const TransactionCard({super.key, required this.tx});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: tx.isExpense ? Colors.red.shade100 : Colors.green.shade100,
          child: Icon(tx.isExpense ? Icons.upload : Icons.download, color: tx.isExpense ? Colors.red : Colors.green),
        ),
        title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${tx.category} • ${DateFormat('dd MMM yyyy').format(tx.date)}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "${tx.isExpense ? '-' : '+'} Rp ${tx.amount.toStringAsFixed(0)}",
              style: TextStyle(color: tx.isExpense ? Colors.red : Colors.green, fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.grey),
              onPressed: () => _confirmDelete(context),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus?"),
        content: const Text("Hapus transaksi ini dari riwayat?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("BATAL")),
          TextButton(
            onPressed: () {
              context.read<FinanceProvider>().deleteTransaction(tx.id);
              Navigator.pop(ctx);
            },
            child: const Text("HAPUS", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}