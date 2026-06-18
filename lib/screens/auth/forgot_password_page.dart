import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../services/auth_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final emailController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService _authService = AuthService();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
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

          const Positioned(top: -80, left: -80, child: AnimatedBlob(size: 250)),

          const Positioned(
            bottom: -100,

            right: -100,

            child: AnimatedBlob(size: 320),
          ),

          Center(
            child: SingleChildScrollView(
              child: FadeInUp(
                duration: const Duration(milliseconds: 800),

                child: Container(
                  width: width > 900 ? 500 : width * 0.92,

                  padding: const EdgeInsets.all(35),

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),

                    borderRadius: BorderRadius.circular(30),

                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),

                  child: Form(
                    key: formKey,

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
                              Icons.lock_reset,

                              color: Colors.white,

                              size: 45,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "Forgot Password",

                          style: GoogleFonts.poppins(
                            fontSize: 30,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Enter your registered email address and we'll send you a password reset link.",

                          textAlign: TextAlign.center,

                          style: GoogleFonts.poppins(color: Colors.white70),
                        ),

                        const SizedBox(height: 30),

                        TextFormField(
                          controller: emailController,

                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Enter email";
                            }

                            if (!value.contains("@")) {
                              return "Enter valid email";
                            }

                            return null;
                          },

                          decoration: InputDecoration(
                            hintText: "Email Address",

                            prefixIcon: const Icon(Icons.email),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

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
                                      if (!formKey.currentState!.validate()) {
                                        return;
                                      }

                                      try {
                                        setState(() {
                                          isLoading = true;
                                        });

                                        await _authService.forgotPassword(
                                          email: emailController.text.trim(),
                                        );

                                        if (!mounted) return;

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Password reset email sent successfully",
                                            ),
                                          ),
                                        );
                                      } catch (e) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(content: Text(e.toString())),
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
                                      "SEND RESET LINK",

                                      style: TextStyle(
                                        color: Colors.white,

                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: const Text("Back To Login"),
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

  @override
  void dispose() {
    emailController.dispose();

    super.dispose();
  }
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
