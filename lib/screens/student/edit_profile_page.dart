import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/auth_service.dart';

class EditProfilePage extends StatefulWidget {
  final Map<String, dynamic> data;

  const EditProfilePage({super.key, required this.data});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final nameController = TextEditingController();

  final mobileController = TextEditingController();

  final collegeController = TextEditingController();

  final branchController = TextEditingController();

  String? selectedYear;

  String? selectedDomain;

  final skillsController = TextEditingController();

  final AuthService authService = AuthService();

  bool loading = false;

  final List<String> yearList = [
    "First Year",
    "Second Year",
    "Third Year",
    "Final Year",
    "Graduated",
  ];

  final List<String> domainList = [
    "Flutter Development",
    "Java Full Stack",
    "Web Development",
    "Cyber Security",
    "AI & Machine Learning",
  ];

  @override
  void initState() {
    super.initState();

    nameController.text = widget.data["name"] ?? "";

    mobileController.text = widget.data["mobile"] ?? "";

    collegeController.text = widget.data["college"] ?? "";

    branchController.text = widget.data["branch"] ?? "";

    selectedYear = widget.data["year"];

    selectedDomain = widget.data["internshipDomain"];

    skillsController.text = (widget.data["skills"] ?? []).join(", ");
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: double.infinity,

        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff020617), Color(0xff0f172a), Color(0xff1e293b)],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),

            child: Container(
              width: width > 900 ? 650 : width * 0.95,

              padding: const EdgeInsets.all(35),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),

                borderRadius: BorderRadius.circular(30),

                border: Border.all(color: Colors.white.withOpacity(0.15)),
              ),

              child: Column(
                children: [
                  Text(
                    "Edit Profile",

                    style: GoogleFonts.poppins(
                      fontSize: 32,

                      fontWeight: FontWeight.bold,

                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Update your professional details",

                    style: GoogleFonts.poppins(color: Colors.white70),
                  ),

                  const SizedBox(height: 35),

                  _buildField(nameController, "Full Name", Icons.person),

                  _buildField(mobileController, "Mobile Number", Icons.phone),

                  _buildField(collegeController, "College Name", Icons.school),

                  _buildField(branchController, "Branch", Icons.code),

                  _dropdownField(
                    hint: "Select Year",
                    icon: Icons.calendar_month,
                    value: selectedYear,
                    items: yearList,
                    onChanged: (value) {
                      setState(() {
                        selectedYear = value;
                      });
                    },
                  ),

                  _dropdownField(
                    hint: "Select Internship Domain",
                    icon: Icons.work,
                    value: selectedDomain,
                    items: domainList,
                    onChanged: (value) {
                      setState(() {
                        selectedDomain = value;
                      });
                    },
                  ),

                  _buildField(
                    skillsController,

                    "Skills (Flutter, Dart, Java)",

                    Icons.star,
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,

                    height: 55,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffff6b6b),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      onPressed:
                          loading
                              ? null
                              : () async {
                                setState(() {
                                  loading = true;
                                });

                                await authService.updateUserProfile(
                                  name: nameController.text.trim(),

                                  mobile: mobileController.text.trim(),

                                  college: collegeController.text.trim(),

                                  branch: branchController.text.trim(),

                                  year: selectedYear ?? "",

                                  internshipDomain: selectedDomain ?? "",

                                  skills:
                                      skillsController.text
                                          .split(",")
                                          .map((e) => e.trim())
                                          .where((e) => e.isNotEmpty)
                                          .toList(),
                                );

                                if (!mounted) return;

                                setState(() {
                                  loading = false;
                                });

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Profile Updated Successfully",
                                    ),

                                    backgroundColor: Colors.green,
                                  ),
                                );

                                Navigator.pop(context, true);
                              },

                      child:
                          loading
                              ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                              : Text(
                                "UPDATE PROFILE",

                                style: GoogleFonts.poppins(
                                  color: Colors.white,

                                  fontWeight: FontWeight.bold,

                                  fontSize: 16,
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
    );
  }

  Widget _buildField(
    TextEditingController controller,

    String hint,

    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),

      child: TextField(
        controller: controller,

        style: const TextStyle(color: Colors.white),

        decoration: InputDecoration(
          hintText: hint,

          hintStyle: const TextStyle(color: Colors.white54),

          prefixIcon: Icon(icon, color: Color(0xffff6b6b)),

          filled: true,

          fillColor: Colors.white.withOpacity(0.08),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),

            borderSide: BorderSide(color: Colors.white24),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),

            borderSide: const BorderSide(color: Color(0xffff6b6b), width: 2),
          ),
        ),
      ),
    );
  }
}

Widget _dropdownField({
  required String hint,
  required IconData icon,
  required String? value,
  required List<String> items,
  required Function(String?) onChanged,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),

    child: DropdownButtonFormField<String>(
      value: value,

      dropdownColor: const Color(0xff1e293b),

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(color: Colors.white54),

        prefixIcon: Icon(icon, color: Color(0xffff6b6b)),

        filled: true,

        fillColor: Colors.white.withOpacity(0.08),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),

          borderSide: const BorderSide(color: Colors.white24),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),

          borderSide: const BorderSide(color: Color(0xffff6b6b), width: 2),
        ),
      ),

      items:
          items.map((item) {
            return DropdownMenuItem(
              value: item,

              child: Text(item, style: const TextStyle(color: Colors.white)),
            );
          }).toList(),

      onChanged: onChanged,
    ),
  );
}
