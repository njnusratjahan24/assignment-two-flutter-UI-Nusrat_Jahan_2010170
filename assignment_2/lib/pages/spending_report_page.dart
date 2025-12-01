import 'package:flutter/material.dart';

// IMPORTANT: Replace this placeholder with your actual name
const String studentName = "Nusrat Jahan";
const Color primaryBlue = Color(0xFF4C6FFF);

class SpendingReportPage extends StatelessWidget {
  const SpendingReportPage({super.key});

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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Monthly Spending Report',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            const MonthlySummaryCard(),
            const SizedBox(height: 30),

            const Text('Spending Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            const SpendingItem(category: 'Food & Drink', amount: '450.00', percentage: 35, color: Colors.red),
            const SpendingItem(category: 'Shopping', amount: '320.00', percentage: 25, color: Colors.blue),
            const SpendingItem(category: 'Housing', amount: '280.00', percentage: 22, color: Color(0xFFFFCC00)),
            const SpendingItem(category: 'Transport', amount: '150.00', percentage: 12, color: Colors.green),
            const SpendingItem(category: 'Other', amount: '70.00', percentage: 6, color: Colors.grey),

            const SizedBox(height: 50), 
          ],
        ),
      ),
    );
  }
}

class MonthlySummaryCard extends StatelessWidget {
  const MonthlySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Total Expenses (Last 30 days)', style: TextStyle(fontSize: 14, color: Colors.black54)),
          const SizedBox(height: 5),
          const Text('-\$1270.00', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red)),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(Icons.arrow_upward, color: Colors.red, size: 16), 
              const SizedBox(width: 4),
              Text('Up 12% from last month', style: TextStyle(fontSize: 14, color: Colors.red.shade700)),
            ],
          ),
        ],
      ),
    );
  }
}

class SpendingItem extends StatelessWidget {
  final String category;
  final String amount;
  final int percentage;
  final Color color;

  const SpendingItem({super.key, required this.category, required this.amount, required this.percentage, required this.color});

  @override
  Widget build(BuildContext context) {
    double progressValue = percentage / 100.0;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(category, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              Text('\$$amount (${percentage}%)', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: progressValue, 
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}