import 'package:flutter/material.dart';
import '../data/models/transaction.dart';
import '../data/services/api_services.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final amountController = TextEditingController();
  final dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: titleController, decoration: InputDecoration(labelText: 'Title')),
              TextFormField(controller: descController, decoration: InputDecoration(labelText: 'Description')),
              TextFormField(controller: amountController, decoration: InputDecoration(labelText: 'Amount'), keyboardType: TextInputType.number),
              TextFormField(controller: dateController, decoration: InputDecoration(labelText: 'Date (e.g., 2025-08-01)')),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    Transaction newTx = Transaction(
                      title: titleController.text,
                      desc: descController.text,
                      amount: double.parse(amountController.text),
                      localDate: dateController.text,
                    );
                    await TransactionService.postTransaction(newTx);
                    Navigator.pop(context, true); // go back with success
                  }
                },
                child: Text('Submit'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
