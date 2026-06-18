import 'package:flutter/material.dart';

class AttendanceManagementPage
    extends StatelessWidget {

  const AttendanceManagementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0F172A),

      appBar: AppBar(
        title:
        const Text(
          "Attendance Management",
        ),
        backgroundColor:
        const Color(0xFF111827),
      ),

      body: ListView(
        padding:
        const EdgeInsets.all(20),
        children: [

          _attendanceTile(
            "Rutik Kohakade",
            "Present",
          ),

          _attendanceTile(
            "Ajay Shinde",
            "Absent",
          ),

          _attendanceTile(
            "Umesh Banjara",
            "Present",
          ),
        ],
      ),
    );
  }

  Widget _attendanceTile(
      String name,
      String status) {

    return Card(
      color:
      const Color(0xFF1E293B),
      child: ListTile(
        title: Text(name),
        trailing: Chip(
          label: Text(status),
          backgroundColor:
          status == "Present"
              ? Colors.green
              : Colors.red,
        ),
      ),
    );
  }
}