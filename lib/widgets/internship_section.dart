import 'dart:ui';

import 'package:com_web/screens/internship/internship_registration_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class InternshipSection extends StatelessWidget {
  const InternshipSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 100,
      ),
      child: Column(
        children: [

          Text(
            "Internship Programs",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Gain real-world experience through our industry-focused internship programs.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 60),

          const InternshipPricingCard(),

          const SizedBox(height: 70),

          Text(
            "Available Domains",
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 40),

          Wrap(
            spacing: 15,
            runSpacing: 15,
            alignment: WrapAlignment.center,
            children: const [

              DomainChip("Flutter Development"),
              DomainChip("Java Full Stack"),
              DomainChip("Spring Boot"),
              DomainChip("Web Development"),
              DomainChip("UI/UX Design"),
              DomainChip("Artificial Intelligence"),
              DomainChip("Machine Learning"),
              DomainChip("Python Development"),
              DomainChip("React JS"),
              DomainChip("Database Management"),
            ],
          ),
        ],
      ),
    );
  }
}

class InternshipPricingCard extends StatelessWidget {
  const InternshipPricingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        maxWidth: 850,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 15,
            sigmaY: 15,
          ),
          child: Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: const Color(0xFFFF6B6B),
                width: 1.5,
              ),
            ),
            child: Column(
              children: [

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B6B),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Text(
                    "MOST POPULAR",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  "3-Month Internship Program",
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "₹1500",
                  style: GoogleFonts.poppins(
                    fontSize: 70,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFFF6B6B),
                  ),
                ),

                Text(
                  "One Time Registration Fee",
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 40),

                const InternshipFeature(
                  icon: Icons.check_circle,
                  title: "3 Months Duration",
                ),

                InternshipFeature(
                  icon: Icons.check_circle,
                  title: "Live Projects",
                ),

                InternshipFeature(
                  icon: Icons.check_circle,
                  title: "Industry Mentorship",
                ),

                InternshipFeature(
                  icon: Icons.check_circle,
                  title: "Internship Certificate",
                ),

                InternshipFeature(
                  icon: Icons.check_circle,
                  title: "Letter of Recommendation",
                ),

                InternshipFeature(
                  icon: Icons.check_circle,
                  title: "Resume Building Support",
                ),

                InternshipFeature(
                  icon: Icons.check_circle,
                  title: "Interview Preparation",
                ),

                const SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFFFF6B6B),
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 20,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                        builder: (context) =>
                    const InternshipRegistrationPage(),
                    ),
                    );
                  },
                  child: const Text(
                    "Apply Now",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 700.ms)
        .slideY(begin: 0.2);
  }
}

class InternshipFeature extends StatelessWidget {
  final IconData icon;
  final String title;

  const InternshipFeature({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        children: [

          Icon(
            icon,
            color: const Color(0xFFFF6B6B),
          ),

          const SizedBox(width: 15),

          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class DomainChip extends StatelessWidget {
  final String title;

  const DomainChip(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFF6B6B)
            .withOpacity(0.15),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: const Color(0xFFFF6B6B),
        ),
      ),
      child: Text(
        title,
        style: GoogleFonts.poppins(),
      ),
    );
  }
}