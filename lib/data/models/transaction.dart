
class Transaction {
  final int? id;
  final String title;
  final double amount;
  final String desc;
  final String localDate;

  Transaction({
    this.id,
    required this.title,
    required this.amount,
    required this.desc,
    required this.localDate,
  });

  // Convert JSON → Dart object
  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      title: json['title']?? 'Untitled',
      desc: json['desc']?? 'No description',
      amount: (json['amount']?? 0).toDouble(),
      localDate: json['localDate']?? 'Unknown localdate',
    );
  }

  // Convert Dart object → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'desc': desc,
    };
  }
}
