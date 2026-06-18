import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentHistoryPage extends StatelessWidget {
  const PaymentHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text("Payment History"),
        backgroundColor: const Color(0xFF111827),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Text(
            "Your Transactions",
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _paymentCard(
            title: "Internship Fee",
            amount: "₹499",
            status: "Success",
            id: "TXN123456789",
            color: Colors.green,
          ),

          const SizedBox(height: 15),

          _paymentCard(
            title: "Certificate Processing",
            amount: "₹199",
            status: "Pending",
            id: "TXN987654321",
            color: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _paymentCard({
    required String title,
    required String amount,
    required String status,
    required String id,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),

              Text(amount,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ],
          ),

          const SizedBox(height: 10),

          Text("Transaction ID: $id",
              style: const TextStyle(color: Colors.grey)),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                status,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B6B),
                ),
                onPressed: () {},
                icon: const Icon(Icons.download, color: Colors.white),
                label: const Text("Invoice",
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}