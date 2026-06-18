
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class InternshipRegistrationPage extends StatefulWidget {
  const InternshipRegistrationPage({super.key});

  @override
  State<InternshipRegistrationPage> createState() =>
      _InternshipRegistrationPageState();
}

class _InternshipRegistrationPageState
    extends State<InternshipRegistrationPage> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final collegeController = TextEditingController();
  final branchController = TextEditingController();
  final skillsController = TextEditingController();

  String? selectedYear;
  String? selectedDomain;

  File? profileImage;
  String? resumeName;

  bool acceptedTerms = false;

  final years = [
    "First Year",
    "Second Year",
    "Third Year",
    "Final Year",
    "Graduate",
  ];

  final domains = [
    "Flutter Development",
    "Java Full Stack",
    "Spring Boot",
    "React Development",
    "AI & ML",
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFFFF6B6B),
        title: const Text(
          "Internship Registration",
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: const Color(0xFF0F172A),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F172A),
              Color(0xFF111827),
              Color(0xFF1E293B),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Container(
                width: width > 900 ? 900 : double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.05),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.white10,
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Icon(
                        Icons.workspace_premium,
                        size: 80,
                        color: Color(0xFFFF6B6B),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Apply For Internship",
                        style: GoogleFonts.poppins(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Kickstart your career with FUTURESKILL",
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 30),
                      GestureDetector(
                        onTap: _pickImage,
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.white10,
                          backgroundImage: profileImage != null
                              ? FileImage(profileImage!)
                              : null,
                          child: profileImage == null
                              ? const Icon(
                            Icons.camera_alt,
                            size: 40,
                            color: Colors.white,
                          )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 30),
                      _field(nameController, "Full Name", Icons.person),
                      const SizedBox(height: 20),
                      _field(emailController, "Email", Icons.email),
                      const SizedBox(height: 20),
                      _field(mobileController, "Mobile", Icons.phone),
                      const SizedBox(height: 20),
                      _field(collegeController, "College Name", Icons.school),
                      const SizedBox(height: 20),
                      _field(branchController, "Branch", Icons.account_tree),
                      const SizedBox(height: 20),
                      DropdownButtonFormField<String>(
                        dropdownColor: const Color(0xFF1E293B),
                        decoration: _input("Select Year", Icons.calendar_month),
                        items: years.map((e) {
                          return DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          );
                        }).toList(),
                        onChanged: (v) => setState(() => selectedYear = v),
                      ),
                      const SizedBox(height: 20),
                      DropdownButtonFormField<String>(
                        dropdownColor: const Color(0xFF1E293B),
                        decoration: _input("Domain", Icons.code),
                        items: domains.map((e) {
                          return DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          );
                        }).toList(),
                        onChanged: (v) => setState(() => selectedDomain = v),
                      ),
                      const SizedBox(height: 20),
                      _field(skillsController, "Skills", Icons.star),
                      const SizedBox(height: 25),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.05),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.upload_file),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                resumeName ?? "Upload Resume PDF",
                              ),
                            ),
                            ElevatedButton(
                              onPressed: _pickResume,
                              child: const Text("Choose File"),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.green.withOpacity(.15),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Internship Benefits",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text("🏆 Internship Certificate"),
                            Text("💻 Live Projects"),
                            Text("🎯 Placement Assistance"),
                            Text("👨‍🏫 Industry Mentorship"),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFF6B6B),
                              Color(0xFFFF8E53),
                            ],
                          ),
                        ),
                        child: const Column(
                          children: [
                            Icon(Icons.payments,
                                color: Colors.white, size: 50),
                            SizedBox(height: 10),
                            Text(
                              "Registration Fee",
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "₹1500",
                              style: TextStyle(
                                fontSize: 34,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      CheckboxListTile(
                        value: acceptedTerms,
                        onChanged: (v) =>
                            setState(() => acceptedTerms = v ?? false),
                        title: const Text(
                          "I agree to Terms & Conditions",
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6B6B),
                          ),
                          onPressed: _submit,
                          child: const Text(
                            "Submit Application",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
      TextEditingController controller,
      String label,
      IconData icon,
      ) {
    return TextFormField(
      controller: controller,
      validator: (v) =>
      v == null || v.isEmpty ? "Required" : null,
      decoration: _input(label, icon),
    );
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white.withOpacity(.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  Future<void> _pickResume() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        resumeName = result.files.single.name;
      });
    }
  }

  void _submit() {
    if (!acceptedTerms) return;

    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Application Submitted Successfully"),
        ),
      );
    }
  }
}
