import 'package:flutter/material.dart';

class MoneyTransferScreen extends StatelessWidget {
  const MoneyTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Transfer")),
      body: Center(child: Text("Transfer functionality here")),
    );
  }
}

class MoneyWithdrawScreen extends StatelessWidget {
  const MoneyWithdrawScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Withdraw")),
      body: Center(child: Text("Withdraw functionality here")),
    );
  }
}

class MoneyInvestScreen extends StatelessWidget {
  const MoneyInvestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Invest")),
      body: Center(child: Text("Invest functionality here")),
    );
  }
}

class MoneyTopUpScreen extends StatelessWidget {
  const MoneyTopUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Top Up")),
      body: Center(child: Text("Top Up functionality here")),
    );
  }
}
