import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../screens/OurServices/FlutterServicePage.dart';
import '../screens/OurServices/ai_service_page.dart';
import '../screens/OurServices/backend_service_page.dart';
import '../screens/OurServices/internship_program_page.dart';
import '../screens/OurServices/uiux_service_page.dart';
import '../screens/OurServices/website_service_page.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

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
            "Our Services",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Professional IT solutions and internship programs designed for students and businesses.",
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

              ServiceCard(
                icon: Icons.phone_android,
                title: "Flutter Development",
                description:
                "Cross-platform Android, iOS and Web applications using Flutter.",
              ),

              ServiceCard(
                icon: Icons.web,
                title: "Website Development",
                description:
                "Modern responsive websites for startups, businesses and institutions.",
              ),

              ServiceCard(
                icon: Icons.storage,
                title: "Backend Development",
                description:
                "Java Spring Boot APIs with secure and scalable architecture.",
              ),

              ServiceCard(
                icon: Icons.school,
                title: "Internship Programs",
                description:
                "Industry-oriented internships with live projects and mentorship.",
              ),

              ServiceCard(
                icon: Icons.design_services,
                title: "UI/UX Design",
                description:
                "Beautiful user interfaces and engaging user experiences.",
              ),

              ServiceCard(
                icon: Icons.smart_toy,
                title: "AI Solutions",
                description:
                "AI-powered applications, chatbots and automation solutions.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool isHovered = false;

  void _navigateToService(BuildContext context) {
    switch (widget.title) {
      case "Flutter Development":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const FlutterServicePage(),
          ),
        );
        break;

      case "Website Development":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const WebsiteServicePage(),
          ),
        );
        break;

      case "Backend Development":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const BackendServicePage(),
          ),
        );
        break;

      case "Internship Programs":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const InternshipDetailsPage(),
          ),
        );
        break;

      case "UI/UX Design":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const UIUXServicePage(),
          ),
        );
        break;

      case "AI Solutions":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AIServicePage(),
          ),
        );
        break;
    }
  }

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
        width: 350,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 75,
                      height: 75,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF6B6B),
                            Color(0xFFFF8E53),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        widget.icon,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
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

                    const SizedBox(height: 20),

                    InkWell(
                      onTap: () {
                        _navigateToService(context);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Learn More",
                            style: GoogleFonts.poppins(
                              color: const Color(0xFFFF6B6B),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward,
                            color: Color(0xFFFF6B6B),
                            size: 18,
                          ),
                        ],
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