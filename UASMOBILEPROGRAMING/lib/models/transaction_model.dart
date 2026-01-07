class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  final bool isExpense;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.isExpense,
  });

  Map<String, dynamic> toMap() => {
    'id': id, 'title': title, 'amount': amount,
    'category': category, 'date': date.toIso8601String(), 'isExpense': isExpense,
  };

  factory TransactionModel.fromMap(Map<dynamic, dynamic> map) => TransactionModel(
    id: map['id'], title: map['title'], amount: map['amount'],
    category: map['category'], date: DateTime.parse(map['date']), isExpense: map['isExpense'],
  );
}