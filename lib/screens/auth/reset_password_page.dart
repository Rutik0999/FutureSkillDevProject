import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() =>
      _ResetPasswordPageState();
}

class _ResetPasswordPageState
    extends State<ResetPasswordPage> {

  final _formKey =
  GlobalKey<FormState>();

  final passwordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  double strength = 0;

  void checkStrength(String password) {
    if (password.length < 6) {
      strength = 0.25;
    } else if (password.length < 8) {
      strength = 0.50;
    } else if (password.length < 10) {
      strength = 0.75;
    } else {
      strength = 1.0;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    final width =
        MediaQuery.of(context).size.width;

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

          const Positioned(
            top: -80,
            left: -80,
            child: AnimatedBlob(
              size: 250,
            ),
          ),

          const Positioned(
            bottom: -100,
            right: -100,
            child: AnimatedBlob(
              size: 300,
            ),
          ),

          Center(
            child: SingleChildScrollView(
              child: FadeInUp(
                child: Container(
                  width: width > 900
                      ? 500
                      : width * 0.92,
                  padding:
                  const EdgeInsets.all(
                    35,
                  ),
                  decoration:
                  BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.08),
                    borderRadius:
                    BorderRadius.circular(
                      30,
                    ),
                    border: Border.all(
                      color: Colors.white
                          .withOpacity(0.1),
                    ),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [

                        Container(
                          width: 90,
                          height: 90,
                          decoration:
                          BoxDecoration(
                            color:
                            const Color(
                              0xFFFF6B6B,
                            ),
                            borderRadius:
                            BorderRadius.circular(
                              25,
                            ),
                          ),
                          child:
                          const Icon(
                            Icons.lock_reset,
                            size: 45,
                            color:
                            Colors.white,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        Text(
                          "Reset Password",
                          style:
                          GoogleFonts
                              .poppins(
                            fontSize: 30,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                            height: 10),

                        Text(
                          "Create a strong new password",
                          style:
                          GoogleFonts
                              .poppins(
                            color:
                            Colors.white70,
                          ),
                        ),

                        const SizedBox(
                            height: 35),

                        TextFormField(
                          controller:
                          passwordController,
                          obscureText:
                          hidePassword,
                          onChanged:
                          checkStrength,
                          validator:
                              (value) {
                            if (value ==
                                null ||
                                value
                                    .isEmpty) {
                              return "Enter password";
                            }
                            return null;
                          },
                          decoration:
                          InputDecoration(
                            hintText:
                            "New Password",
                            prefixIcon:
                            const Icon(
                              Icons.lock,
                            ),
                            suffixIcon:
                            IconButton(
                              icon: Icon(
                                hidePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed:
                                  () {
                                setState(
                                        () {
                                      hidePassword =
                                      !hidePassword;
                                    });
                              },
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

                        const SizedBox(
                            height: 15),

                        LinearProgressIndicator(
                          value: strength,
                          minHeight: 8,
                          borderRadius:
                          BorderRadius.circular(
                            10,
                          ),
                        ),

                        const SizedBox(
                            height: 25),

                        TextFormField(
                          controller:
                          confirmPasswordController,
                          obscureText:
                          hideConfirmPassword,
                          validator:
                              (value) {
                            if (value !=
                                passwordController
                                    .text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                          decoration:
                          InputDecoration(
                            hintText:
                            "Confirm Password",
                            prefixIcon:
                            const Icon(
                              Icons.lock_outline,
                            ),
                            suffixIcon:
                            IconButton(
                              icon: Icon(
                                hideConfirmPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed:
                                  () {
                                setState(
                                        () {
                                      hideConfirmPassword =
                                      !hideConfirmPassword;
                                    });
                              },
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

                        const SizedBox(
                            height: 35),

                        SizedBox(
                          width:
                          double.infinity,
                          height: 55,
                          child:
                          ElevatedButton(
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                0xFFFF6B6B,
                              ),
                            ),
                            onPressed:
                                () {

                              if (_formKey
                                  .currentState!
                                  .validate()) {

                                showDialog(
                                  context:
                                  context,
                                  builder:
                                      (_) =>
                                      AlertDialog(
                                        title:
                                        const Text(
                                          "Success",
                                        ),
                                        content:
                                        const Text(
                                          "Password Updated Successfully",
                                        ),
                                        actions: [

                                          TextButton(
                                            onPressed:
                                                () {

                                              Navigator.pop(
                                                  context);

                                              Navigator.pop(
                                                  context);
                                            },
                                            child:
                                            const Text(
                                              "Login",
                                            ),
                                          ),
                                        ],
                                      ),
                                );
                              }
                            },
                            child:
                            const Text(
                              "UPDATE PASSWORD",
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight.bold,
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
        ],
      ),
    );
  }
}

class AnimatedBlob
    extends StatefulWidget {

  final double size;

  const AnimatedBlob({
    super.key,
    required this.size,
  });

  @override
  State<AnimatedBlob> createState() =>
      _AnimatedBlobState();
}

class _AnimatedBlobState
    extends State<AnimatedBlob>
    with SingleTickerProviderStateMixin {

  late AnimationController
  controller;

  @override
  void initState() {
    super.initState();

    controller =
    AnimationController(
      vsync: this,
      duration:
      const Duration(
        seconds: 8,
      ),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {

    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {

        return Transform.rotate(
          angle:
          controller.value * pi,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration:
            BoxDecoration(
              shape:
              BoxShape.circle,
              gradient:
              LinearGradient(
                colors: [
                  const Color(
                    0xFFFF6B6B,
                  ).withOpacity(0.3),
                  Colors.blue
                      .withOpacity(0.2),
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