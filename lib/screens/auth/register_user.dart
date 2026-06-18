import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final mobileController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final collegeController = TextEditingController();

  final branchController = TextEditingController();

  // final yearController = TextEditingController();

  // final internshipController = TextEditingController();

  final skillsController = TextEditingController();

  final AuthService _authService = AuthService();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool acceptedTerms = false;
  bool isLoading = false;

  String? selectedYear;
  String? selectedDomain;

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
    // "MERN Stack",
    // "Python Development",
    // "AI & Machine Learning",
    // "Data Science",
    "Web Development",
    // "Cloud Computing",
    "Cyber Security",
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isDesktop = width > 900;

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF1E293B),
                  Color(0xFF111827),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          const Positioned(
            top: -100,
            left: -80,
            child: AnimatedBlob(size: 250),
          ),

          const Positioned(
            bottom: -100,
            right: -80,
            child: AnimatedBlob(size: 300),
          ),

          Center(
            child: SingleChildScrollView(
              child: FadeInUp(
                duration: const Duration(milliseconds: 800),
                child: Container(
                  width: isDesktop ? 550 : width * 0.92,
                  padding: const EdgeInsets.all(35),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        ZoomIn(
                          child: Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF6B6B),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: const Icon(
                              Icons.person_add,
                              color: Colors.white,
                              size: 45,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "Create Account",
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Join FUTURESKILL DEVELOPERS",
                          style: GoogleFonts.poppins(color: Colors.white70),
                        ),

                        const SizedBox(height: 30),

                        _buildTextField(
                          controller: nameController,
                          hint: "Full Name",
                          icon: Icons.person,
                        ),

                        const SizedBox(height: 20),

                        _buildTextField(
                          controller: emailController,
                          hint: "Email Address",
                          icon: Icons.email,
                        ),

                        const SizedBox(height: 20),

                        _buildTextField(
                          controller: mobileController,
                          hint: "Mobile Number",
                          icon: Icons.phone,
                        ),

                        const SizedBox(height: 20),

                        _buildTextField(
                          controller: collegeController,
                          hint: "College Name",
                          icon: Icons.school,
                        ),

                        const SizedBox(height: 20),

                        _buildTextField(
                          controller: branchController,
                          hint: "Branch",
                          icon: Icons.code,
                        ),

                        const SizedBox(height: 20),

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

                        const SizedBox(height: 20),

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

                        const SizedBox(height: 20),

                        _buildTextField(
                          controller: skillsController,
                          hint: "Skills (comma separated)",
                          icon: Icons.star,
                        ),

                        const SizedBox(height: 20),

                        TextFormField(
                          controller: passwordController,
                          obscureText: obscurePassword,
                          decoration: InputDecoration(
                            hintText: "Password",
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  obscurePassword = !obscurePassword;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextFormField(
                          controller: confirmPasswordController,
                          obscureText: obscureConfirmPassword,
                          validator: (value) {
                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "Confirm Password",
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                obscureConfirmPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  obscureConfirmPassword =
                                      !obscureConfirmPassword;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        CheckboxListTile(
                          value: acceptedTerms,
                          onChanged: (value) {
                            setState(() {
                              acceptedTerms = value!;
                            });
                          },
                          title: const Text("I agree to Terms & Conditions"),
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF6B6B),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onPressed:
                                isLoading
                                    ? null
                                    : () async {
                                      if (!_formKey.currentState!.validate()) {
                                        return;
                                      }

                                      if (!acceptedTerms) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Accept Terms & Conditions",
                                            ),
                                          ),
                                        );
                                        return;
                                      }

                                      try {
                                        setState(() {
                                          isLoading = true;
                                        });

                                        await _authService.registerUser(
                                          name: nameController.text.trim(),

                                          email: emailController.text.trim(),

                                          mobile: mobileController.text.trim(),

                                          password:
                                              passwordController.text.trim(),

                                          college:
                                              collegeController.text.trim(),

                                          branch: branchController.text.trim(),

                                          year: selectedYear!,

                                          internshipDomain: selectedDomain!,

                                          skills: skillsController.text
                                              .trim()
                                              .split(","),
                                        );
                                        if (!mounted) return;

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Account Created Successfully",
                                            ),
                                          ),
                                        );

                                        Navigator.pop(context);
                                      } on FirebaseAuthException catch (e) {
                                        print("Firebase Error Code: ${e.code}");
                                        print(
                                          "Firebase Error Message: ${e.message}",
                                        );

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              e.message ??
                                                  "Registration Failed",
                                            ),
                                          ),
                                        );
                                      } finally {
                                        if (mounted) {
                                          setState(() {
                                            isLoading = false;
                                          });
                                        }
                                      }
                                    },
                            child:
                                isLoading
                                    ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                    : const Text(
                                      "CREATE ACCOUNT",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                          ),
                        ),
                        const SizedBox(height: 25),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account?"),

                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("Login"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Required";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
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
  return DropdownButtonFormField<String>(
    value: value,

    dropdownColor: const Color(0xFF1E293B),

    decoration: InputDecoration(
      hintText: hint,

      prefixIcon: Icon(icon),

      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
    ),

    items:
        items.map((item) {
          return DropdownMenuItem<String>(
            value: item,

            child: Text(item, style: const TextStyle(color: Colors.white)),
          );
        }).toList(),

    onChanged: onChanged,

    validator: (value) {
      if (value == null) {
        return "Please select $hint";
      }

      return null;
    },
  );
}

class AnimatedBlob extends StatefulWidget {
  final double size;

  const AnimatedBlob({super.key, required this.size});

  @override
  State<AnimatedBlob> createState() => _AnimatedBlobState();
}

class _AnimatedBlobState extends State<AnimatedBlob>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        return Transform.rotate(
          angle: controller.value * pi,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFFF6B6B).withOpacity(0.3),
                  Colors.blue.withOpacity(0.2),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
