import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentDashboardPage extends StatelessWidget {
  const StudentDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 1000;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      drawer: isDesktop
          ? null
          : const Drawer(
        child: DashboardSidebar(),
      ),

      body: Row(
        children: [

          if (isDesktop)
            const DashboardSidebar(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Text(
                    "Welcome Back 👋",
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Track your internship progress",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFF6B6B),
                          Color(0xFFFF8E53),
                        ],
                      ),
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Internship Progress",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const LinearProgressIndicator(
                          value: 0.70,
                          minHeight: 10,
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "70% Completed",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [

                      _dashboardCard(
                        "Payment Status",
                        "Paid",
                        Icons.payment,
                        Colors.green,
                      ),

                      _dashboardCard(
                        "Certificate",
                        "Pending",
                        Icons.workspace_premium,
                        Colors.orange,
                      ),

                      _dashboardCard(
                        "Tasks",
                        "12 Completed",
                        Icons.task_alt,
                        Colors.blue,
                      ),

                      _dashboardCard(
                        "Attendance",
                        "92%",
                        Icons.calendar_month,
                        Colors.purple,
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Recent Notifications",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  _notificationTile(
                    "Task Submission Deadline Tomorrow",
                  ),

                  _notificationTile(
                    "Certificate Generation In Progress",
                  ),

                  _notificationTile(
                    "New Internship Module Added",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashboardCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Column(
        children: [

          Icon(
            icon,
            size: 40,
            color: color,
          ),

          const SizedBox(height: 15),

          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(title),
        ],
      ),
    );
  }

  Widget _notificationTile(
      String title,
      ) {
    return Card(
      color: const Color(0xFF1E293B),
      child: ListTile(
        leading: const Icon(
          Icons.notifications,
          color: Colors.orange,
        ),
        title: Text(title),
      ),
    );
  }
}

class DashboardSidebar extends StatelessWidget {
  const DashboardSidebar({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 250,
      color: const Color(0xFF111827),
      child: Column(
        children: [

          const SizedBox(height: 40),

          const CircleAvatar(
            radius: 40,
            child: Icon(
              Icons.person,
              size: 40,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Student",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          _menuItem(Icons.home, "Dashboard"),
          _menuItem(Icons.person, "Profile"),
          _menuItem(Icons.task, "Tasks"),
          _menuItem(Icons.payment, "Payments"),
          _menuItem(Icons.workspace_premium,
              "Certificates"),
          _menuItem(Icons.settings, "Settings"),

          const Spacer(),

          _menuItem(Icons.logout, "Logout"),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _menuItem(
      IconData icon,
      String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {},
    );
  }
}