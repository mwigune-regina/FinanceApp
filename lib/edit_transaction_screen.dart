import 'package:flutter/material.dart';
import '../data/models/transaction.dart';
import '../data/services/api_services.dart';

class EditTransactionScreen extends StatefulWidget {
  final Transaction transaction;
  const EditTransactionScreen({super.key, required this.transaction});

  @override
  State<EditTransactionScreen> createState() => _EditTransactionScreenState();
}

class _EditTransactionScreenState extends State<EditTransactionScreen> {
  late TextEditingController titleController;
  late TextEditingController descController;
  late TextEditingController amountController;
  late TextEditingController dateController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.transaction.title);
    descController = TextEditingController(text: widget.transaction.desc);
    amountController = TextEditingController(text: widget.transaction.amount.toString());
    dateController = TextEditingController(text: widget.transaction.localDate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: InputDecoration(labelText: 'Title')),
            TextField(controller: descController, decoration: InputDecoration(labelText: 'Description')),
            TextField(controller: amountController, decoration: InputDecoration(labelText: 'Amount')),
            TextField(controller: dateController, decoration: InputDecoration(labelText: 'Date')),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                Transaction updated = Transaction(
                  id: widget.transaction.id,
                  title: titleController.text,
                  desc: descController.text,
                  amount: double.parse(amountController.text),
                  localDate: dateController.text,
                );
                await TransactionService.updateTransaction(widget.transaction.id!, updated);
                Navigator.pop(context, true);
              },
              child: Text('Update'),
            )
          ],
        ),
      ),
    );
  }
}
