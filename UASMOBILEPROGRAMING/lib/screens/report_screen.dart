import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FinanceProvider>();
    bool hasData = provider.transactions.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text("Laporan & Arus Kas")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Perbandingan Dana", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            SizedBox(
              height: 200,
              child: hasData ? PieChart(
                PieChartData(sections: [
                  PieChartSectionData(value: provider.totalIncome, color: Colors.green, title: 'Masuk', radius: 50, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  PieChartSectionData(value: provider.totalExpense, color: Colors.red, title: 'Keluar', radius: 50, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ]),
              ) : const Center(child: Text("Tidak ada data")),
            ),

            const SizedBox(height: 30),
            const Text("Analisis Pengeluaran", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Card(
              color: Colors.red[50],
              child: ListTile(
                leading: const Icon(Icons.warning, color: Colors.red),
                title: const Text("Kategori Terboros"),
                trailing: Text(provider.topExpenseCategory, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.red)),
              ),
            ),

            const SizedBox(height: 20),
            const Text("Arus Kas (Summary)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            _buildSummaryRow("Pemasukan", provider.totalIncome, Colors.green),
            _buildSummaryRow("Pengeluaran", provider.totalExpense, Colors.red),
            const Divider(),
            _buildSummaryRow("Saldo Akhir", provider.totalBalance, Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text("Rp ${value.toStringAsFixed(0)}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}