import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  bool _isCardVisible = true;
  bool _isCardLocked = false;
  final PageController _pageController = PageController();
  int _currentCardIndex = 0;

  final List<Map<String, dynamic>> _cards = [
    {
      'type': 'Primary Card',
      'number': '1234 5678 9012 3456',
      'holder': 'REGINA MWIGUNE',
      'expiry': '12/28',
      'cvv': '123',
      'balance': 41379.00,
      'color': Colors.deepPurple,
      'gradient': [Colors.deepPurple, Colors.purple],
    },
    {
      'type': 'Savings Card',
      'number': '9876 5432 1098 7654',
      'holder': 'REGINA MWIGUNE',
      'expiry': '06/27',
      'cvv': '456',
      'balance': 15234.50,
      'color': Colors.teal,
      'gradient': [Colors.teal, Colors.cyan],
    },
    {
      'type': 'Business Card',
      'number': '1111 2222 3333 4444',
      'holder': 'REGINA MWIGUNE',
      'expiry': '09/29',
      'cvv': '789',
      'balance': 8976.25,
      'color': Colors.orange,
      'gradient': [Colors.orange, Colors.amber],
    },
  ];

  final List<Map<String, dynamic>> _quickActions = [
    {'icon': Icons.lock, 'label': 'Lock Card', 'action': 'lock'},
    {'icon': Icons.visibility_off, 'label': 'Hide Card', 'action': 'hide'},
    {'icon': Icons.receipt, 'label': 'Statements', 'action': 'statements'},
    {'icon': Icons.settings, 'label': 'Settings', 'action': 'settings'},
  ];

  final List<Map<String, String>> _recentTransactions = [
    {
      'merchant': 'Amazon',
      'amount': '-\$89.99',
      'date': 'Aug 24, 2025',
      'category': 'Shopping',
    },
    {
      'merchant': 'Starbucks',
      'amount': '-\$4.50',
      'date': 'Aug 24, 2025',
      'category': 'Food & Drink',
    },
    {
      'merchant': 'Netflix',
      'amount': '-\$15.99',
      'date': 'Aug 23, 2025',
      'category': 'Entertainment',
    },
    {
      'merchant': 'Salary Deposit',
      'amount': '+\$3,000.00',
      'date': 'Aug 22, 2025',
      'category': 'Income',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleQuickAction(String action) {
    switch (action) {
      case 'lock':
        setState(() {
          _isCardLocked = !_isCardLocked;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isCardLocked ? 'Card Locked' : 'Card Unlocked'),
            backgroundColor: _isCardLocked ? Colors.red : Colors.green,
          ),
        );
        break;
      case 'hide':
        setState(() {
          _isCardVisible = !_isCardVisible;
        });
        break;
      case 'statements':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Statements feature coming soon!')),
        );
        break;
      case 'settings':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Card settings coming soon!')),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Cards',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Add new card feature coming soon!')),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Card Carousel
          SizedBox(
            height: 220,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentCardIndex = index;
                });
              },
              itemCount: _cards.length,
              itemBuilder: (context, index) {
                final card = _cards[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  child: _buildCreditCard(card),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Card Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _cards.asMap().entries.map((entry) {
              return Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentCardIndex == entry.key
                      ? Colors.deepPurple
                      : Colors.grey[300],
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 30),

          // Quick Actions
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _quickActions.map((action) {
              return _buildQuickAction(action);
            }).toList(),
          ),

          const SizedBox(height: 30),

          // Recent Transactions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Transactions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View all transactions coming soon!')),
                  );
                },
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Transaction List
          ...(_recentTransactions.take(4).map((transaction) {
            return _buildTransactionItem(transaction);
          }).toList()),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildCreditCard(Map<String, dynamic> card) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: card['gradient'],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: card['color'].withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                card['type'],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Icon(
                _isCardLocked ? Icons.lock : Icons.lock_open,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
          const Spacer(),
          Text(
            _isCardVisible ? card['number'] : '**** **** **** ${card['number'].substring(15)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'CARD HOLDER',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    card['holder'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'EXPIRES',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    card['expiry'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'BALANCE',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '\$${card['balance'].toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(Map<String, dynamic> action) {
    return GestureDetector(
      onTap: () => _handleQuickAction(action['action']),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              action['icon'],
              color: Colors.deepPurple,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            action['label'],
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(Map<String, String> transaction) {
    final isPositive = transaction['amount']!.startsWith('+');
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isPositive ? Colors.green[100] : Colors.red[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isPositive ? Icons.arrow_downward : Icons.arrow_upward,
              color: isPositive ? Colors.green : Colors.red,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction['merchant']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  transaction['category']!,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction['amount']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: isPositive ? Colors.green : Colors.black,
                ),
              ),
              Text(
                transaction['date']!,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}