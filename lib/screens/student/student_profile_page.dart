import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  late Future<DocumentSnapshot> userData;

  String getInternshipTitle(String domain) {
    switch (domain) {
      case "Flutter Development":
        return "Flutter Developer Intern";

      case "Java Full Stack":
        return "Java Full Stack Developer Intern";

      case "Web Development":
        return "Web Developer Intern";

      case "Cyber Security":
        return "Cyber Security Intern";

      case "AI & Machine Learning":
        return "AI/ML Intern";

      default:
        return "Developer Intern";
    }
  }

  @override
  void initState() {
    super.initState();

    userData = getUserData();
  }

  Future<DocumentSnapshot> getUserData() async {
    User? user = _auth.currentUser;

    return await _firestore.collection("users").doc(user!.uid).get();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),

        title: const Text("My Profile"),
      ),

      body: FutureBuilder<DocumentSnapshot>(
        future: userData,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("Profile Data Not Found"));
          }

          Map<String, dynamic> data =
              snapshot.data!.data() as Map<String, dynamic>;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(25),

            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1000),

                child: Column(
                  children: [
                    // Profile Card
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(25),

                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),

                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 60,

                            backgroundColor: Color(0xFFFF6B6B),

                            child: Icon(
                              Icons.person,

                              size: 70,

                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            data["name"] ?? "Student",

                            style: GoogleFonts.poppins(
                              fontSize: 28,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            getInternshipTitle(data["internshipDomain"] ?? ""),

                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 20),

                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF6B6B),
                            ),

                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => EditProfilePage(data: data),
                                ),
                              );

                              if (result == true) {
                                setState(() {
                                  userData = getUserData();
                                });
                              }
                            },

                            icon: const Icon(Icons.edit, color: Colors.white),

                            label: const Text(
                              "Edit Profile",

                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Information Section
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(25),

                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),

                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Column(
                        children: [
                          _infoTile(Icons.email, "Email", data["email"] ?? ""),

                          _infoTile(
                            Icons.phone,

                            "Mobile",

                            data["mobile"] ?? "",
                          ),

                          _infoTile(
                            Icons.school,
                            "College",
                            data["college"] ?? "",
                          ),

                          _infoTile(Icons.code, "Branch", data["branch"] ?? ""),

                          _infoTile(
                            Icons.calendar_month,
                            "Year",
                            data["year"] ?? "",
                          ),

                          _infoTile(
                            Icons.work,
                            "Internship Domain",
                            data["internshipDomain"] ?? "",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Skills
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(25),

                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),

                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Skills",

                            style: GoogleFonts.poppins(
                              fontSize: 22,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Wrap(
                            spacing: 10,

                            runSpacing: 10,

                            children:
                                (data["skills"] as List<dynamic>? ?? [])
                                    .map(
                                      (skill) =>
                                          Chip(label: Text(skill.toString())),
                                    )
                                    .toList(),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Resume
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(25),

                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),

                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Column(
                        children: [
                          const Icon(
                            Icons.picture_as_pdf,

                            size: 70,

                            color: Colors.red,
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Resume.pdf",

                            style: GoogleFonts.poppins(fontSize: 18),
                          ),

                          const SizedBox(height: 15),

                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),

                            onPressed: () async {
                              final result = await Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (_) => EditProfilePage(data: data),
                                ),
                              );

                              if (result == true) {
                                setState(() {});
                              }
                            },

                            label: const Text(
                              "Upload Resume",

                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFFF6B6B)),

      title: Text(title),

      subtitle: Text(value),
    );
  }
}
