import 'package:flutter/material.dart';

class PaymentManagementPage
    extends StatelessWidget {

  const PaymentManagementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0F172A),

      appBar: AppBar(
        title:
        const Text("Payments"),
        backgroundColor:
        const Color(0xFF111827),
      ),

      body: ListView(
        padding:
        const EdgeInsets.all(20),
        children: [

          _paymentCard(
            "Rutik Kohakade",
            "₹1500",
            "Success",
          ),

          _paymentCard(
            "Ajay Shinde",
            "₹1500",
            "Pending",
          ),

          _paymentCard(
            "Umesh Banjara",
            "₹1500",
            "Success",
          ),
        ],
      ),
    );
  }

  Widget _paymentCard(
      String name,
      String amount,
      String status) {

    return Card(
      color:
      const Color(0xFF1E293B),
      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),
      child: ListTile(
        leading: const Icon(
          Icons.payment,
        ),
        title: Text(name),
        subtitle: Text(amount),
        trailing: Chip(
          label: Text(status),
          backgroundColor:
          status == "Success"
              ? Colors.green
              : Colors.orange,
        ),
      ),
    );
  }
}