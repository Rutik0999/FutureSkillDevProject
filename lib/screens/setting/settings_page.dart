import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = true;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color(0xFF111827),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Text(
            "App Settings",
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _settingsTile(
            icon: Icons.lock,
            title: "Change Password",
            onTap: () {},
          ),

          SwitchListTile(
            value: darkMode,
            activeColor: Colors.green,
            title: const Text("Dark Mode",
                style: TextStyle(color: Colors.white)),
            onChanged: (val) {
              setState(() => darkMode = val);
            },
          ),

          SwitchListTile(
            value: notifications,
            activeColor: Colors.green,
            title: const Text("Notification Preferences",
                style: TextStyle(color: Colors.white)),
            onChanged: (val) {
              setState(() => notifications = val);
            },
          ),

          const SizedBox(height: 20),

          _settingsTile(
            icon: Icons.logout,
            title: "Logout",
            color: Colors.red,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    Color color = Colors.white,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title,
            style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: Colors.grey, size: 16),
        onTap: onTap,
      ),
    );
  }
}