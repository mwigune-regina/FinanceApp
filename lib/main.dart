import 'package:flutter/material.dart';
import 'package:flutter_application_2/add_transaction_screen.dart';
import 'package:flutter_application_2/data/models/transaction.dart';
import 'package:flutter_application_2/data/services/api_services.dart';
import 'package:flutter_application_2/edit_transaction_screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(FinanceApp());
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class TransactionListWidget extends StatefulWidget {
  const TransactionListWidget({super.key});

  @override
  _TransactionListWidgetState createState() => _TransactionListWidgetState();
}

class _TransactionListWidgetState extends State<TransactionListWidget> {
  List<Transaction> transactions = [];
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final fetchedTransactions = await TransactionService.getAllTransactions();

      setState(() {
        transactions = fetchedTransactions;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  Future<void> postHardcodedTransaction() async {
    await TransactionService.postHardcodedTransaction();
    loadTransactions();
  }

  Future<void> deleteTransaction(int id) async {
    await TransactionService.deleteTransaction(id);
    loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transactions')),
      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTransactionScreen()),
          );
          if (result == true)
            loadTransactions(); // refresh after successful add
        },
        child: const Icon(Icons.add),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Error: $error'),
                      ElevatedButton(
                        onPressed: loadTransactions,
                        child: Text('Retry'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = transactions[index];
                    print('Transaction: ${transaction.toJson()}');
                    return ListTile(
                      title: Text(transaction.title),
                      subtitle: Text(transaction.desc),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => EditTransactionScreen(
                                        transaction: transaction)),
                              );
                              if (result == true)
                                loadTransactions(); // refresh after update
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async {
                              await TransactionService.deleteTransaction(
                                  transaction.id!);
                              loadTransactions(); // Refresh the list
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final List<Map<String, String>> transactions = [
    {
      'title': 'Youtube',
      'desc': 'Subscription Payment',
      'amount': '\$15.00',
      'date': '16 May 2024'
    },
    {
      'title': 'Stripe',
      'desc': 'Monthly Salary',
      'amount': '+\$3,000',
      'date': '15 May 2024'
    },
    {
      'title': 'Google Play',
      'desc': 'E-book Purchase',
      'amount': '\$139.00',
      'date': '14 May 2024'
    },
    {
      'title': 'OVO',
      'desc': 'Top Up E-Money',
      'amount': '\$180.00',
      'date': '18 May 2024'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Card'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Hello, Regina!\nWelcome back',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('YOUR BALANCE',
                        style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 5),
                    const Text(
                      '\$41,379.00',
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        ActionIcon(label: 'Transfer', icon: Icons.send),
                        ActionIcon(label: 'Withdraw', icon: Icons.money_off),
                        ActionIcon(label: 'Invest', icon: Icons.trending_up),
                        ActionIcon(label: 'Top Up', icon: Icons.add),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: ListTile(
                title: Text(
                    "Let's check your Financial Insight for the month of June!"),
                leading: CircleAvatar(
                    backgroundColor: Colors.deepPurple,
                    child: Icon(Icons.lightbulb, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Recent Transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                //TransactionListScreen();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => TransactionListWidget()),
                );
              },
              child: Text('View All Transactions'),
            ),
            const SizedBox(height: 10),
            ...transactions.map((tx) => ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (tx['title'] == 'Youtube')
                            FaIcon(FontAwesomeIcons.youtube,
                                color: Colors.red, size: 28),
                          if (tx['title'] == 'Stripe')
                            FaIcon(FontAwesomeIcons.stripe,
                                color: Colors.indigo, size: 28),
                          if (tx['title'] == 'Google Play')
                            FaIcon(FontAwesomeIcons.googlePlay,
                                color: Colors.green, size: 28),
                          if (tx['title'] == 'OVO')
                            CircleAvatar(
                              backgroundColor: Colors.deepPurple,
                              radius: 14,
                              child: Text(
                                'O',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          const SizedBox(width: 12),
                          Text(
                            tx['title']!,
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 40.0),
                        child: Text(
                          tx['desc']!,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        tx['amount']!,
                        style: TextStyle(
                          color: tx['amount']!.startsWith('+')
                              ? Colors.green
                              : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tx['date']!,
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      )
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class ActionIcon extends StatelessWidget {
  final String label;
  final IconData icon;

  const ActionIcon({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.deepPurple,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(label)
      ],
    );
  }
}
