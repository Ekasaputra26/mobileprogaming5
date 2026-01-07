import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';

class DatabaseHelper {
  static const String boxName = "finance_box";

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  static Future<void> addTransaction(TransactionModel tx) async {
    var box = Hive.box(boxName);
    await box.add(tx.toMap());
  }

  static List<TransactionModel> getAllTransactions() {
    var box = Hive.box(boxName);
    return box.values.map((e) => TransactionModel.fromMap(e)).toList();
  }

  static Future<void> deleteTransaction(String id) async {
    var box = Hive.box(boxName);
    final Map<dynamic, dynamic> map = box.toMap();
    final dynamic keyToDelete = map.keys.firstWhere(
          (key) => map[key]['id'] == id,
      orElse: () => null,
    );
    if (keyToDelete != null) {
      await box.delete(keyToDelete);
    }
  }
}