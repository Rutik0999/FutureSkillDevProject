import 'package:flutter/material.dart';

class TaskManagementPage
    extends StatelessWidget {

  const TaskManagementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0F172A),

      appBar: AppBar(
        title:
        const Text("Task Management"),
        backgroundColor:
        const Color(0xFF111827),
      ),

      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: () {},
        label:
        const Text("Create Task"),
      ),

      body: ListView(
        padding:
        const EdgeInsets.all(20),
        children: [

          _taskCard(
            "Flutter Login UI",
            "15 June 2026",
          ),

          _taskCard(
            "Dashboard Design",
            "20 June 2026",
          ),
        ],
      ),
    );
  }

  Widget _taskCard(
      String title,
      String dueDate) {

    return Card(
      color:
      const Color(0xFF1E293B),
      child: ListTile(
        leading:
        const Icon(Icons.task),
        title: Text(title),
        subtitle:
        Text("Due: $dueDate"),
      ),
    );
  }
}