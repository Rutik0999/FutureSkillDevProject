import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'admin_dashboard_page.dart';

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() =>
      _AdminLoginPageState();
}

class _AdminLoginPageState
    extends State<AdminLoginPage> {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool obscurePassword = true;
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F172A),
              Color(0xFF1E293B),
            ],
          ),
        ),
        child: Center(
          child: FadeInUp(
            child: Container(
              width: 450,
              padding:
              const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color:
                Colors.white.withOpacity(
                  0.08,
                ),
                borderRadius:
                BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisSize:
                MainAxisSize.min,
                children: [

                  const CircleAvatar(
                    radius: 45,
                    backgroundColor:
                    Color(0xFFFF6B6B),
                    child: Icon(
                      Icons.admin_panel_settings,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Admin Login",
                    style:
                    GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  TextField(
                    controller:
                    emailController,
                    decoration:
                    const InputDecoration(
                      labelText: "Email",
                      prefixIcon:
                      Icon(Icons.email),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller:
                    passwordController,
                    obscureText:
                    obscurePassword,
                    decoration:
                    InputDecoration(
                      labelText:
                      "Password",
                      prefixIcon:
                      const Icon(
                        Icons.lock,
                      ),
                      suffixIcon:
                      IconButton(
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            obscurePassword =
                            !obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),

                  CheckboxListTile(
                    value: rememberMe,
                    onChanged: (value) {
                      setState(() {
                        rememberMe =
                        value!;
                      });
                    },
                    title:
                    const Text(
                      "Remember Me",
                    ),
                  ),

                  const SizedBox(height: 15),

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
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const AdminDashboardPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "LOGIN",
                        style: TextStyle(
                          color:
                          Colors.white,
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
}