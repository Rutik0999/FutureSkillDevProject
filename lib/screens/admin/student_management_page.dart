import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentManagementPage
    extends StatelessWidget {
  const StudentManagementPage(
      {super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text(
          "Student Management",
        ),
        backgroundColor:
        const Color(0xFF111827),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
          20,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Text(
              "Registered Students",
              style:
              GoogleFonts.poppins(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              decoration:
              InputDecoration(
                hintText:
                "Search Student",
                prefixIcon:
                const Icon(
                  Icons.search,
                ),
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                    15,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: [

                  _studentCard(
                    "Rutik Kohakade",
                    "Flutter",
                    "Approved",
                  ),

                  _studentCard(
                    "Ajay Shinde",
                    "Java",
                    "Pending",
                  ),

                  _studentCard(
                    "Umesh Banjara",
                    "Python",
                    "Approved",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _studentCard(
      String name,
      String domain,
      String status,
      ) {
    return Card(
      color:
      const Color(0xFF1E293B),
      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),
      child: ListTile(
        leading:
        const CircleAvatar(
          child: Icon(
            Icons.person,
          ),
        ),
        title: Text(name),
        subtitle:
        Text(domain),
        trailing: Row(
          mainAxisSize:
          MainAxisSize.min,
          children: [

            Chip(
              label:
              Text(status),
            ),

            IconButton(
              icon: const Icon(
                Icons.edit,
              ),
              onPressed: () {},
            ),

            IconButton(
              icon: const Icon(
                Icons.delete,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}