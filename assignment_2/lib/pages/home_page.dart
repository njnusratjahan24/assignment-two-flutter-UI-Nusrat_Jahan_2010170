import 'package:flutter/material.dart';

// IMPORTANT: Replace this placeholder with your actual name
const String studentName = "Nusrat Jahan";
const Color primaryBlue = Color(0xFF4C6FFF);

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
            backgroundColor: primaryBlue,
            child: Text('NJ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Welcome back,', style: TextStyle(color: Colors.black54, fontSize: 14)),
            Text(studentName, style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              const MainBalanceCard(primaryBlue: primaryBlue),
              const SizedBox(height: 25),
              const ActionButtonsRow(primaryBlue: primaryBlue),
              const SizedBox(height: 30),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Recent Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('View All', style: TextStyle(color: primaryBlue, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 15),

              const TransactionItem(title: 'Netflix Subscription', subtitle: 'Entertainment · Today', amount: '-19.99', isExpense: true, icon: Icons.movie_outlined),
              const TransactionItem(title: 'Coffee Shop', subtitle: 'Food & Drink · Today', amount: '-4.50', isExpense: true, icon: Icons.coffee),
              const TransactionItem(title: 'Salary Deposit', subtitle: 'Income · Yesterday', amount: '+3500.00', isExpense: false, icon: Icons.monetization_on),
              const TransactionItem(title: 'Grocery Store', subtitle: 'Shopping · Yesterday', amount: '-55.80', isExpense: true, icon: Icons.shopping_cart_outlined),
              const TransactionItem(title: 'Amazon Purchase', subtitle: 'Shopping · 2 days ago', amount: '-120.45', isExpense: true, icon: Icons.shopping_bag_outlined),
              
              const SizedBox(height: 50), 
            ],
          ),
        ),
      ),
    );
  }
}

class MainBalanceCard extends StatelessWidget {
  final Color primaryBlue;
  const MainBalanceCard({super.key, required this.primaryBlue});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: primaryBlue,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: primaryBlue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
              Icon(Icons.delete_outline, color: Colors.white.withOpacity(0.8)), 
            ],
          ),
          const SizedBox(height: 5),
          const Text('\$8,945.32', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Savings: \$5,500', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Row(
                  children: [
                    Text('Last 30 days: ', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('+\$300', style: TextStyle(color: Colors.white, fontSize: 12)),
                    Icon(Icons.arrow_right_alt, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ActionButtonsRow extends StatelessWidget {
  final Color primaryBlue;
  const ActionButtonsRow({super.key, required this.primaryBlue});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ActionButton(icon: Icons.swap_horiz_outlined, label: 'Transfer', primaryBlue: primaryBlue),
        ActionButton(icon: Icons.payment_outlined, label: 'Pay Bills', primaryBlue: primaryBlue),
        ActionButton(icon: Icons.link_outlined, label: 'Invest', primaryBlue: primaryBlue),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color primaryBlue;

  const ActionButton({super.key, required this.icon, required this.label, required this.primaryBlue});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
            ],
          ),
          child: Icon(icon, color: primaryBlue, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
      ],
    );
  }
}

class TransactionItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final bool isExpense;
  final IconData icon;

  const TransactionItem({super.key, required this.title, required this.subtitle, required this.amount, required this.isExpense, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                 BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5, offset: const Offset(0, 2)),
              ],
            ),
            child: Icon(icon, color: Colors.black87, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isExpense ? Colors.red.shade700 : Colors.green.shade700,
            ),
          ),
        ],
      ),
    );
  }
}