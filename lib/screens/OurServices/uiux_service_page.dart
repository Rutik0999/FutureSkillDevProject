import 'package:com_web/widgets/contact_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class UIUXServicePage extends StatelessWidget {
  const UIUXServicePage({super.key});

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
          "UI/UX Design",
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
                    child: _leftSection(),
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
                  _leftSection(),
                ],
              ),
            ),

            /// SERVICES

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 70,
              ),
              child: Column(
                children: [

                  Text(
                    "Design Services",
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

                      ServiceCard(
                        icon: Icons.phone_android,
                        title: "Mobile App UI",
                        description:
                        "Modern Android & iOS application interfaces.",
                      ),

                      ServiceCard(
                        icon: Icons.web,
                        title: "Web Design",
                        description:
                        "Responsive and modern website designs.",
                      ),

                      ServiceCard(
                        icon: Icons.design_services,
                        title: "Figma Design",
                        description:
                        "Professional UI design and prototyping.",
                      ),

                      ServiceCard(
                        icon: Icons.psychology,
                        title: "UX Research",
                        description:
                        "User research and usability testing.",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// DESIGN PROCESS

            Container(
              width: double.infinity,
              color: const Color(0xFF0F172A),
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 80,
              ),
              child: Column(
                children: [

                  Text(
                    "Our Design Process",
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

                      ProcessCard(
                        step: "01",
                        title: "Research",
                      ),

                      ProcessCard(
                        step: "02",
                        title: "Wireframe",
                      ),

                      ProcessCard(
                        step: "03",
                        title: "Prototype",
                      ),

                      ProcessCard(
                        step: "04",
                        title: "Testing",
                      ),

                      ProcessCard(
                        step: "05",
                        title: "Final Design",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// STATS

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 80,
              ),
              child: Column(
                children: [

                  Text(
                    "Design Achievements",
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

                      StatCard(
                        value: "100+",
                        title: "UI Screens",
                      ),

                      StatCard(
                        value: "50+",
                        title: "Projects",
                      ),

                      StatCard(
                        value: "20+",
                        title: "Clients",
                      ),

                      StatCard(
                        value: "95%",
                        title: "Satisfaction",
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
                    "Need Stunning UI/UX Design?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Let's build beautiful digital experiences together.",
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
                      "Contact Designer",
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

  Widget _leftSection() {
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
          child: const Text("🎨 Creative Design Solutions"),
        ),

        const SizedBox(height: 25),

        Text(
          "UI/UX\nDesign Services",
          style: GoogleFonts.poppins(
            fontSize: 56,
            fontWeight: FontWeight.bold,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "Creating beautiful, user-friendly and modern digital experiences for web and mobile applications.",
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
          Icons.design_services,
          size: 160,
          color: Colors.white,
        ),
      ),
    ).animate().fadeIn().scale();
  }
}

class ServiceCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Container(
      width: 300,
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

class ProcessCard extends StatelessWidget {
  final String step;
  final String title;

  const ProcessCard({
    super.key,
    required this.step,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            step,
            style: GoogleFonts.poppins(
              fontSize: 40,
              color: const Color(0xFFFF6B6B),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String value;
  final String title;

  const StatCard({
    super.key,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 38,
              color: const Color(0xFFFF6B6B),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(),
          ),
        ],
      ),
    );
  }
}