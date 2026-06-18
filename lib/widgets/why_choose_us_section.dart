import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class WhyChooseUsSection extends StatelessWidget {
  const WhyChooseUsSection({super.key});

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
            "Why Choose Us",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "We help students gain practical industry experience through internships and real-world projects.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 70),

          Wrap(
            spacing: 25,
            runSpacing: 25,
            alignment: WrapAlignment.center,
            children: const [

              WhyCard(
                icon: Icons.code,
                title: "Live Projects",
                description:
                "Work on real-world projects and gain practical development experience.",
              ),

              WhyCard(
                icon: Icons.workspace_premium,
                title: "Industry Certificate",
                description:
                "Receive an internship completion certificate recognized by industry professionals.",
              ),

              WhyCard(
                icon: Icons.groups,
                title: "Expert Mentorship",
                description:
                "Learn directly from experienced developers and mentors.",
              ),

              WhyCard(
                icon: Icons.trending_up,
                title: "Career Growth",
                description:
                "Improve your technical skills and prepare for job opportunities.",
              ),

              WhyCard(
                icon: Icons.support_agent,
                title: "Interview Preparation",
                description:
                "Mock interviews and career guidance to help you succeed.",
              ),

              WhyCard(
                icon: Icons.laptop_mac,
                title: "Latest Technologies",
                description:
                "Learn Flutter, Java, Spring Boot, React, AI, and more.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class WhyCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const WhyCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<WhyCard> createState() => _WhyCardState();
}

class _WhyCardState extends State<WhyCard> {

  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          isHovered = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovered = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 340,
        padding: const EdgeInsets.all(25),
        transform: Matrix4.identity()
          ..scale(isHovered ? 1.05 : 1.0),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 15,
              sigmaY: 15,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isHovered
                      ? const Color(0xFFFF6B6B)
                      : Colors.white10,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF6B6B),
                            Color(0xFFFF8E53),
                          ],
                        ),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: Icon(
                        widget.icon,
                        color: Colors.white,
                        size: 35,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      widget.description,
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        height: 1.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 700.ms)
          .slideY(begin: 0.2),
    );
  }
}