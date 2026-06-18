import 'package:com_web/widgets/contact_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class FlutterServicePage extends StatelessWidget {
  const FlutterServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF050816),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // ================= HERO =================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 100,
              ),
              child: Column(
                children: [

                  const Icon(
                    Icons.flutter_dash,
                    size: 90,
                    color: Color(0xFFFF6B6B),
                  )
                      .animate()
                      .scale(duration: 700.ms),

                  const SizedBox(height: 25),

                  Text(
                    "Flutter App Development",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: width > 900 ? 50 : 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Build beautiful Android, iOS and Web applications using Flutter.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 40),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xFFFF6B6B),
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 35,
                        vertical: 18,
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Request Quote",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ================= SERVICES =================

            Padding(
              padding: const EdgeInsets.all(30),
              child: Wrap(
                spacing: 25,
                runSpacing: 25,
                alignment: WrapAlignment.center,
                children: const [

                  FeatureCard(
                    icon: Icons.phone_android,
                    title: "Android Apps",
                  ),

                  FeatureCard(
                    icon: Icons.phone_iphone,
                    title: "iOS Apps",
                  ),

                  FeatureCard(
                    icon: Icons.web,
                    title: "Web Apps",
                  ),

                  FeatureCard(
                    icon: Icons.cloud,
                    title: "Firebase",
                  ),

                  FeatureCard(
                    icon: Icons.api,
                    title: "REST APIs",
                  ),

                  FeatureCard(
                    icon: Icons.payment,
                    title: "Payment Gateway",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),

            // ================= TECH STACK =================

            Text(
              "Technology Stack",
              style: GoogleFonts.poppins(
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: const [

                TechChip("Flutter"),
                TechChip("Dart"),
                TechChip("Firebase"),
                TechChip("ASP.NET Core"),
                TechChip("REST API"),
                TechChip("MySQL"),
                TechChip("Razorpay"),
              ],
            ),

            const SizedBox(height: 100),

            // ================= PROCESS =================

            Text(
              "Development Process",
              style: GoogleFonts.poppins(
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 50),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: const [

                StepCard("1", "Requirement"),
                StepCard("2", "UI Design"),
                StepCard("3", "Development"),
                StepCard("4", "Testing"),
                StepCard("5", "Deployment"),
                StepCard("6", "Support"),
              ],
            ),

            const SizedBox(height: 100),

            // ================= CTA =================

            Container(
              margin: const EdgeInsets.all(30),
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius:
                BorderRadius.circular(30),
              ),
              child: Column(
                children: [

                  Text(
                    "Have a Flutter Project?",
                    style: GoogleFonts.poppins(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Let's build something amazing together.",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xFFFF6B6B),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ContactSection(),
                        ),
                      );
                    },
                    child: const Text(
                      "Contact Us",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius:
        BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            color: const Color(0xFFFF6B6B),
            size: 50,
          ),

          const SizedBox(height: 15),

          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class TechChip extends StatelessWidget {
  final String title;

  const TechChip(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor:
      const Color(0xFFFF6B6B),
      label: Text(title),
    );
  }
}

class StepCard extends StatelessWidget {
  final String step;
  final String title;

  const StepCard(
      this.step,
      this.title, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 170,
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius:
        BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [

          CircleAvatar(
            radius: 28,
            backgroundColor:
            const Color(0xFFFF6B6B),
            child: Text(
              step,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}