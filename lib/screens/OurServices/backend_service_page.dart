import 'package:com_web/widgets/contact_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class BackendServicePage extends StatelessWidget {
  const BackendServicePage({super.key});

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
          "Backend Development",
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
                    child: _buildLeftSection(),
                  ),

                  Expanded(
                    child: _buildRightSection(),
                  ),
                ],
              )
                  : Column(
                children: [

                  _buildRightSection(),

                  const SizedBox(height: 40),

                  _buildLeftSection(),
                ],
              ),
            ),

            /// FEATURES
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 60,
              ),
              child: Column(
                children: [

                  Text(
                    "Backend Services We Provide",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 50),

                  Wrap(
                    spacing: 25,
                    runSpacing: 25,
                    alignment: WrapAlignment.center,
                    children: const [

                      BackendFeatureCard(
                        icon: Icons.api,
                        title: "REST APIs",
                        description:
                        "Robust and scalable RESTful API development.",
                      ),

                      BackendFeatureCard(
                        icon: Icons.storage,
                        title: "Database Design",
                        description:
                        "SQL Server, MySQL and MongoDB integration.",
                      ),

                      BackendFeatureCard(
                        icon: Icons.security,
                        title: "Authentication",
                        description:
                        "JWT Authentication and role-based authorization.",
                      ),

                      BackendFeatureCard(
                        icon: Icons.cloud,
                        title: "Cloud Deployment",
                        description:
                        "Deploy applications on Azure and AWS.",
                      ),

                      BackendFeatureCard(
                        icon: Icons.speed,
                        title: "Performance",
                        description:
                        "Highly optimized backend architecture.",
                      ),

                      BackendFeatureCard(
                        icon: Icons.sync_alt,
                        title: "API Integration",
                        description:
                        "Third-party API integration and automation.",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// TECHNOLOGY STACK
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
                    "Technology Stack",
                    style: GoogleFonts.poppins(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: const [

                      TechChip("ASP.NET Core"),
                      TechChip("C#"),
                      TechChip("SQL Server"),
                      TechChip("MySQL"),
                      TechChip("MongoDB"),
                      TechChip("JWT"),
                      TechChip("Swagger"),
                      TechChip("Azure"),
                      TechChip("AWS"),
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
                    "Need a Powerful Backend?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "We build scalable backend systems for startups and enterprises.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 30),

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
          ],
        ),
      ),
    );
  }

  Widget _buildLeftSection() {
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
          child: const Text("⚡ Enterprise Backend Solutions"),
        ),

        const SizedBox(height: 25),

        Text(
          "Backend\nDevelopment",
          style: GoogleFonts.poppins(
            fontSize: 56,
            fontWeight: FontWeight.bold,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "We create secure, scalable and high-performance backend systems using ASP.NET Core, SQL Server, JWT Authentication and Cloud Technologies.",
          style: GoogleFonts.poppins(
            fontSize: 18,
            color: Colors.white70,
            height: 1.8,
          ),
        ),

        const SizedBox(height: 35),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B6B),
          ),
          onPressed: () {},
          child: const Text(
            "Get Backend Solution",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
      ],
    ).animate().fadeIn().slideX(begin: -0.2);
  }

  Widget _buildRightSection() {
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
          Icons.storage,
          size: 160,
          color: Colors.white,
        ),
      ),
    ).animate().fadeIn().scale();
  }
}

class BackendFeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const BackendFeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [

          Icon(
            icon,
            size: 60,
            color: const Color(0xFFFF6B6B),
          ),

          const SizedBox(height: 20),

          Text(
            title,
            textAlign: TextAlign.center,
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

class TechChip extends StatelessWidget {
  final String title;

  const TechChip(this.title, {super.key});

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