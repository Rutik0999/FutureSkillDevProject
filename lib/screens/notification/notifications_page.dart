import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: const Color(0xFF111827),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Text(
            "Recent Updates",
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _notificationCard(
            title: "New Task Assigned",
            desc: "Complete your Flutter UI module",
            icon: Icons.task,
            color: Colors.blue,
          ),

          _notificationCard(
            title: "Mentor Message",
            desc: "Please update your project report",
            icon: Icons.message,
            color: Colors.green,
          ),

          _notificationCard(
            title: "Certificate Update",
            desc: "Your certificate is under review",
            icon: Icons.workspace_premium,
            color: Colors.orange,
          ),

          _notificationCard(
            title: "Attendance Alert",
            desc: "You missed today's session",
            icon: Icons.warning,
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _notificationCard({
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [

          Icon(icon, color: color, size: 40),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),

                const SizedBox(height: 5),

                Text(desc,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}