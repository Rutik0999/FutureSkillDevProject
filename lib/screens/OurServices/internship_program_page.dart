import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../internship/internship_registration_page.dart';

class InternshipDetailsPage extends StatelessWidget {
  const InternshipDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050816),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Internship Program",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// HERO SECTION

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 80,
              ),
              child: isDesktop
                  ? Row(
                children: [
                  Expanded(
                    child: _leftSection(context),
                  ),
                  Expanded(
                    child: _rightSection(),
                  ),
                ],
              )
                  : Column(
                children: [
                  _rightSection(),
                  const SizedBox(height: 40),
                  _leftSection(context),
                ],
              ),
            ),

            /// PROGRAM HIGHLIGHTS

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 70,
              ),
              child: Column(
                children: [

                  Text(
                    "Program Highlights",
                    style: GoogleFonts.poppins(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 50),

                  Wrap(
                    spacing: 25,
                    runSpacing: 25,
                    alignment: WrapAlignment.center,
                    children: const [

                      HighlightCard(
                        icon: Icons.laptop,
                        title: "Live Projects",
                        description:
                        "Work on real-world projects used in industry.",
                      ),

                      HighlightCard(
                        icon: Icons.people,
                        title: "Expert Mentorship",
                        description:
                        "Guidance from experienced developers.",
                      ),

                      HighlightCard(
                        icon: Icons.workspace_premium,
                        title: "Certificate",
                        description:
                        "Industry-recognized internship certificate.",
                      ),

                      HighlightCard(
                        icon: Icons.work,
                        title: "Placement Support",
                        description:
                        "Resume building and interview preparation.",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// INTERNSHIP DOMAINS

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 80,
              ),
              color: const Color(0xFF0F172A),
              child: Column(
                children: [

                  Text(
                    "Available Internship Domains",
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: const [

                      DomainChip("Flutter Development"),
                      DomainChip("Java Full Stack"),
                      DomainChip("Python Full Stack"),
                      DomainChip("React Development"),
                      DomainChip("Data Science"),
                      DomainChip("Machine Learning"),
                      DomainChip("UI/UX Design"),
                      DomainChip("AI Development"),
                    ],
                  ),
                ],
              ),
            ),

            /// INTERNSHIP DETAILS

            Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [

                  Text(
                    "Internship Details",
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Wrap(
                    spacing: 25,
                    runSpacing: 25,
                    alignment: WrapAlignment.center,
                    children: const [

                      DetailCard(
                        icon: Icons.schedule,
                        title: "Duration",
                        value: "3 Months",
                      ),

                      DetailCard(
                        icon: Icons.currency_rupee,
                        title: "Program Fee",
                        value: "₹1500",
                      ),

                      DetailCard(
                        icon: Icons.language,
                        title: "Mode",
                        value: "Online + Offline",
                      ),

                      DetailCard(
                        icon: Icons.workspace_premium,
                        title: "Certificate",
                        value: "Included",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// CTA

            Padding(
              padding: const EdgeInsets.all(60),
              child: Column(
                children: [

                  Text(
                    "Ready To Start Your Career?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Join our internship program and gain real industry experience.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 35),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6B6B),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 20,
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const InternshipRegistrationPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Apply Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _leftSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFFF6B6B).withOpacity(.15),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            "🚀 Industry Internship Program",
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "Launch Your\nCareer With Us",
          style: GoogleFonts.poppins(
            fontSize: 58,
            fontWeight: FontWeight.bold,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "Gain practical experience through live projects, expert mentorship, certificate programs, and placement assistance.",
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: 18,
            height: 1.8,
          ),
        ),
      ],
    ).animate().fadeIn().slideX(begin: -0.2);
  }

  Widget _rightSection() {
    return Container(
      height: 420,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF6B6B),
            Color(0xFFFF8E53),
          ],
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.school,
          size: 150,
          color: Colors.white,
        ),
      ),
    ).animate().fadeIn().scale();
  }
}

class HighlightCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const HighlightCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 55,
            color: const Color(0xFFFF6B6B),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class DetailCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const DetailCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 45,
            color: const Color(0xFFFF6B6B),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 22,
              color: const Color(0xFFFF6B6B),
              fontWeight: FontWeight.bold,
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
        horizontal: 25,
        vertical: 12,
      ),
      decoration: BoxDecoration(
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