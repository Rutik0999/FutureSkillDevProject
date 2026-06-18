import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop =
        MediaQuery.of(context).size.width > 1000;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 100,
      ),
      child: Column(
        children: [

          Text(
            "About Us",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            "Building Future Developers Through Innovation & Technology",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 70),

          isDesktop
              ? const DesktopAbout()
              : const MobileAbout(),

          const SizedBox(height: 80),

          const MissionVisionSection(),

          const SizedBox(height: 80),

          const CompanyValuesSection(),
        ],
      ),
    );
  }
}

class DesktopAbout extends StatelessWidget {
  const DesktopAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Expanded(
          child: Container(
            height: 450,
            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFF6B6B),
                  Color(0xFFFF8E53),
                ],
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.business,
                size: 120,
                color: Colors.white,
              ),
            ),
          ),
        ),

        const SizedBox(width: 50),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Text(
                "Who We Are",
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "FUTURESKILL DEVELOPERS LLP is a technology company focused on providing internships, software development services, and career-focused training programs for students and fresh graduates.",
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  color: Colors.white70,
                  height: 1.8,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "We bridge the gap between academic learning and industry requirements through live projects, mentorship, and real-world development experience.",
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  color: Colors.white70,
                  height: 1.8,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MobileAbout extends StatelessWidget {
  const MobileAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          height: 250,
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(30),
            gradient: const LinearGradient(
              colors: [
                Color(0xFFFF6B6B),
                Color(0xFFFF8E53),
              ],
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.business,
              size: 100,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 30),

        Text(
          "Who We Are",
          style: GoogleFonts.poppins(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "FUTURESKILL DEVELOPERS LLP is committed to helping students gain practical experience through internships and live projects.",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: Colors.white70,
            height: 1.8,
          ),
        ),
      ],
    );
  }
}

class MissionVisionSection extends StatelessWidget {
  const MissionVisionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 25,
      runSpacing: 25,
      alignment: WrapAlignment.center,
      children: const [

        AboutCard(
          icon: Icons.rocket_launch,
          title: "Our Mission",
          description:
          "To empower students with practical industry skills and career opportunities.",
        ),

        AboutCard(
          icon: Icons.visibility,
          title: "Our Vision",
          description:
          "To become India's leading internship and software development company.",
        ),
      ],
    );
  }
}

class CompanyValuesSection extends StatelessWidget {
  const CompanyValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(
          "Our Core Values",
          style: GoogleFonts.poppins(
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 40),

        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: const [

            ValueChip("Innovation"),
            ValueChip("Integrity"),
            ValueChip("Learning"),
            ValueChip("Excellence"),
            ValueChip("Teamwork"),
            ValueChip("Growth"),
          ],
        ),
      ],
    );
  }
}

class AboutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const AboutCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius:
      BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 15,
          sigmaY: 15,
        ),
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white
                .withOpacity(0.05),
            borderRadius:
            BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white10,
            ),
          ),
          child: Column(
            children: [

              Icon(
                icon,
                color: const Color(
                  0xFFFF6B6B,
                ),
                size: 50,
              ),

              const SizedBox(height: 20),

              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight:
                  FontWeight.bold,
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
        ),
      ),
    );
  }
}

class ValueChip extends StatelessWidget {
  final String title;

  const ValueChip(this.title,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(50),
        color: const Color(
          0xFFFF6B6B,
        ).withOpacity(0.15),
        border: Border.all(
          color: const Color(
            0xFFFF6B6B,
          ),
        ),
      ),
      child: Text(
        title,
        style: GoogleFonts.poppins(),
      ),
    );
  }
}