import 'dart:convert';

import 'package:flutter_application_2/data/models/transaction.dart';
import 'package:http/http.dart' as http;

class TransactionService {
  static const String baseUrl = 'http://10.0.2.2:8080/api/transactions/'; // For Android emulator
  // Use 'http://localhost:8080/api/transactions' for iOS simulator
  // Use your actual server IP for physical devices

  // Fetch all transactions
  static Future<List<Transaction>> getAllTransactions() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
      );
      const success=200;
      if (response.statusCode == success) {
        List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Transaction.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load transactions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching transactions: $e');
    }
  }
  // Fetch transactions by user ID
  static Future<List<Transaction>> getTransactionsByUserId(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user/$userId'),
        headers: {'Content-Type': 'application/json'},
      );
      const success=200;
      if (response.statusCode == success) {
        List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Transaction.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load user transactions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching user transactions: $e');
    }
  }

  // Create new transaction
  static Future<Transaction> postTransaction(Transaction transaction) async {
    Transaction hardcoded= Transaction(title: "Netflix", desc: "Subscription Payment", amount: 20.00, localDate:'2025-08-04');
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(transaction.toJson()),
      );

      if (response.statusCode == 201|| response.statusCode==200) {
        return Transaction.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create transaction: ${response.statusCode}');
      }}
  //   } catch (e) {
  //     throw Exception('Error creating transaction: $e');
  //   }
  // }

  // Fetch paginated transactions
  static Future<List<Transaction>> getTransactionsPaginated(int page, int size) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/paginated?page=$page&size=$size'),
        headers: {'Content-Type': 'application/json'},
      );
      const success=200;
      if (response.statusCode == success) {
        Map<String, dynamic> responseData = json.decode(response.body);
        List<dynamic> jsonList = responseData['content'];
        return jsonList.map((json) => Transaction.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load paginated transactions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching paginated transactions: $e');
    }
  }

 static Future<void> deleteTransaction(int id) async {
  final response = await http.delete(
    Uri.parse('$baseUrl$id'),
    headers: {'Content-Type': 'application/json'},
  );

  if (response.statusCode != 200) {
    throw Exception('Failed to delete transaction: ${response.statusCode}');
  }
}

static Future<void> postHardcodedTransaction() async {
  final Transaction hardcoded = Transaction(
    title: "Netflix",
    desc: "Subscription Payment",
    amount: 20.00,
    localDate: '2025-08-04',
  );

  await postTransaction(hardcoded);
}

static Future<void> updateTransaction(int id, Transaction updatedTransaction) async {
  final response = await http.put(
    Uri.parse('$baseUrl$id'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode(updatedTransaction.toJson()),
  );

  if (response.statusCode != 200) {
    throw Exception('Failed to update transaction: ${response.statusCode}');
  }
}


}