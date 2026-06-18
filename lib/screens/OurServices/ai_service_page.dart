import 'package:com_web/widgets/contact_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class AIServicePage extends StatelessWidget {
  const AIServicePage({super.key});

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
          "AI Solutions",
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

            /// SERVICES

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 70,
              ),
              child: Column(
                children: [

                  Text(
                    "AI Services",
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

                      AIServiceCard(
                        icon: Icons.smart_toy,
                        title: "AI Chatbots",
                        description:
                        "Custom AI-powered chatbots for websites and businesses.",
                      ),

                      AIServiceCard(
                        icon: Icons.auto_awesome,
                        title: "Generative AI",
                        description:
                        "Text generation, content creation and AI assistants.",
                      ),

                      AIServiceCard(
                        icon: Icons.analytics,
                        title: "Machine Learning",
                        description:
                        "Predictive analytics and intelligent decision systems.",
                      ),

                      AIServiceCard(
                        icon: Icons.settings_suggest,
                        title: "Automation",
                        description:
                        "Business workflow automation using AI solutions.",
                      ),

                      AIServiceCard(
                        icon: Icons.visibility,
                        title: "Computer Vision",
                        description:
                        "Image processing and object detection systems.",
                      ),

                      AIServiceCard(
                        icon: Icons.record_voice_over,
                        title: "AI Voice Assistant",
                        description:
                        "Voice-enabled smart assistant applications.",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// TECHNOLOGY STACK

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
                    "AI Technology Stack",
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

                      TechChip("OpenAI"),
                      TechChip("Gemini"),
                      TechChip("Python"),
                      TechChip("TensorFlow"),
                      TechChip("PyTorch"),
                      TechChip("LangChain"),
                      TechChip("Machine Learning"),
                      TechChip("NLP"),
                      TechChip("Computer Vision"),
                    ],
                  ),
                ],
              ),
            ),

            /// PROJECT SHOWCASE

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 80,
              ),
              child: Column(
                children: [

                  Text(
                    "AI Project Showcase",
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

                      ProjectCard(
                        icon: Icons.chat,
                        title: "Customer Support Bot",
                      ),

                      ProjectCard(
                        icon: Icons.shopping_cart,
                        title: "E-Commerce AI Assistant",
                      ),

                      ProjectCard(
                        icon: Icons.school,
                        title: "Student Learning Assistant",
                      ),

                      ProjectCard(
                        icon: Icons.business,
                        title: "Business Analytics AI",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// CTA SECTION

            Padding(
              padding: const EdgeInsets.all(60),
              child: Column(
                children: [

                  Text(
                    "Transform Your Business With AI",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Build intelligent applications powered by Artificial Intelligence.",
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
                          builder: (_) => const ContactSection (),
                        ),
                      );
                    },
                    child: const Text(
                      "Get AI Solution",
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
          child: const Text("🤖 Artificial Intelligence Solutions"),
        ),

        const SizedBox(height: 25),

        Text(
          "AI Powered\nFuture",
          style: GoogleFonts.poppins(
            fontSize: 58,
            fontWeight: FontWeight.bold,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "We build AI-powered applications, intelligent chatbots, automation systems and machine learning solutions for businesses.",
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: 18,
            height: 1.8,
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
          Icons.smart_toy,
          size: 160,
          color: Colors.white,
        ),
      ),
    ).animate().fadeIn().scale();
  }
}

class AIServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const AIServiceCard({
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

class ProjectCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const ProjectCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            size: 60,
            color: const Color(0xFFFF6B6B),
          ),

          const SizedBox(height: 15),

          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 18,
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