import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDashboardPage
    extends StatelessWidget {
  const AdminDashboardPage(
      {super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0F172A),

      body: Row(
        children: [

          const AdminSidebar(),

          Expanded(
            child: SingleChildScrollView(
              padding:
              const EdgeInsets.all(
                25,
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Text(
                    "Admin Dashboard",
                    style:
                    GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 25),

                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [

                      _dashboardCard(
                        "Students",
                        "150",
                        Icons.people,
                        Colors.blue,
                      ),

                      _dashboardCard(
                        "Internships",
                        "12",
                        Icons.work,
                        Colors.orange,
                      ),

                      _dashboardCard(
                        "Payments",
                        "₹2.5L",
                        Icons.payments,
                        Colors.green,
                      ),

                      _dashboardCard(
                        "Certificates",
                        "120",
                        Icons.workspace_premium,
                        Colors.purple,
                      ),
                    ],
                  ),

                  const SizedBox(
                      height: 30),

                  Text(
                    "Recent Activities",
                    style:
                    GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 15),

                  Card(
                    color:
                    const Color(
                      0xFF1E293B,
                    ),
                    child:
                    const ListTile(
                      leading: Icon(
                        Icons.person_add,
                      ),
                      title: Text(
                        "New Student Registered",
                      ),
                    ),
                  ),

                  Card(
                    color:
                    const Color(
                      0xFF1E293B,
                    ),
                    child:
                    const ListTile(
                      leading: Icon(
                        Icons.payment,
                      ),
                      title: Text(
                        "New Payment Received",
                      ),
                    ),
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
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:
        const Color(0xFF1E293B),
        borderRadius:
        BorderRadius.circular(
          20,
        ),
      ),
      child: Column(
        children: [

          Icon(
            icon,
            size: 45,
            color: color,
          ),

          const SizedBox(height: 15),

          Text(
            value,
            style:
            const TextStyle(
              fontSize: 28,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          Text(title),
        ],
      ),
    );
  }
}

class AdminSidebar
    extends StatelessWidget {
  const AdminSidebar(
      {super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 250,
      color:
      const Color(0xFF111827),
      child: Column(
        children: [

          const SizedBox(height: 40),

          const CircleAvatar(
            radius: 40,
            child: Icon(
              Icons.admin_panel_settings,
              size: 40,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Admin",
            style:
            GoogleFonts.poppins(
              fontSize: 24,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          _menu(
            Icons.dashboard,
            "Dashboard",
          ),

          _menu(
            Icons.people,
            "Students",
          ),

          _menu(
            Icons.work,
            "Internships",
          ),

          _menu(
            Icons.payment,
            "Payments",
          ),

          _menu(
            Icons.task,
            "Tasks",
          ),

          _menu(
            Icons.workspace_premium,
            "Certificates",
          ),

          _menu(
            Icons.settings,
            "Settings",
          ),

          const Spacer(),

          _menu(
            Icons.logout,
            "Logout",
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _menu(
      IconData icon,
      String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {},
    );
  }
}