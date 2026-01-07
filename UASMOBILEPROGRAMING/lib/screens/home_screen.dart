import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';
import 'report_screen.dart';
import 'add_transaction_screen.dart';
import '../widgets/transaction_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FinanceProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Dashboard Keuangan"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue[600],
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue,
                  blurRadius: 10,
                  offset: const Offset(0, 0),
                )
              ],
            ),
            child: Column(
              children: [
                const Text("Total Saldo", style: TextStyle(color: Colors.white70)),
                Text(
                    "Rp ${provider.totalBalance.toStringAsFixed(0)}",
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _miniSummary("Pemasukan", provider.totalIncome),
                    _miniSummary("Pengeluaran", provider.totalExpense),
                  ],
                )
              ],
            ),
          ),

          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportScreen()),
              );
            },
            icon: const Icon(Icons.analytics),
            label: const Text("Buka Analisis & Grafik"),
          ),

          const Divider(),

          Expanded(
            child: provider.transactions.isEmpty
                ? const Center(child: Text("Belum ada riwayat transaksi"))
                : ListView.builder(
              itemCount: provider.transactions.length,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemBuilder: (context, index) {
                return TransactionCard(tx: provider.transactions[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen())
        ),
        backgroundColor: Colors.blue[600],
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _miniSummary(String label, double value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(
            "Rp ${value.toStringAsFixed(0)}",
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
        ),
      ],
    );
  }
}