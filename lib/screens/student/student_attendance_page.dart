import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    const totalDays = 60;
    const presentDays = 55;
    const absentDays = 5;

    final attendance =
        presentDays / totalDays;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text(
          "Attendance",
        ),
        backgroundColor:
        const Color(0xFF111827),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Text(
              "Attendance Overview",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding:
              const EdgeInsets.all(25),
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

                  const Text(
                    "91.67%",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      Colors.green,
                    ),
                  ),

                  const SizedBox(
                      height: 15),

                  LinearProgressIndicator(
                    value: attendance,
                    minHeight: 10,
                    borderRadius:
                    BorderRadius
                        .circular(10),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [

                Expanded(
                  child: _card(
                    "Present",
                    "$presentDays",
                    Colors.green,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: _card(
                    "Absent",
                    "$absentDays",
                    Colors.red,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: _card(
                    "Working Days",
                    "$totalDays",
                    Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Text(
              "Monthly Records",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _attendanceTile(
              "June 2026",
              "28 / 30",
            ),

            _attendanceTile(
              "July 2026",
              "27 / 30",
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                    0xFFFF6B6B,
                  ),
                ),
                onPressed: () {},
                icon: const Icon(
                  Icons.download,
                  color: Colors.white,
                ),
                label: const Text(
                  "Download Attendance Report",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(
      String title,
      String value,
      Color color) {
    return Container(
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
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight:
              FontWeight.bold,
              color: color,
            ),
          ),
          Text(title),
        ],
      ),
    );
  }

  Widget _attendanceTile(
      String month,
      String days) {
    return Card(
      color: const Color(0xFF1E293B),
      child: ListTile(
        leading: const Icon(
          Icons.calendar_month,
        ),
        title: Text(month),
        trailing: Text(days),
      ),
    );
  }
}