import 'package:com_web/widgets/contact_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class WebsiteServicePage extends StatelessWidget {
  const WebsiteServicePage({super.key});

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
                    Icons.web,
                    size: 100,
                    color: Color(0xFFFF6B6B),
                  )
                      .animate()
                      .scale(duration: 700.ms),

                  const SizedBox(height: 25),

                  Text(
                    "Website Development",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: width > 900 ? 55 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Modern, Responsive & SEO Friendly Websites",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Wrap(
                    spacing: 20,
                    runSpacing: 15,
                    alignment: WrapAlignment.center,
                    children: [

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xFFFF6B6B),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 18,
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Get Website Quote",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 18,
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "View Portfolio",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ================= SERVICES =================

            _sectionTitle("Website Solutions"),

            const SizedBox(height: 50),

            Wrap(
              spacing: 25,
              runSpacing: 25,
              alignment: WrapAlignment.center,
              children: const [

                WebsiteFeatureCard(
                  icon: Icons.business,
                  title: "Business Website",
                  description:
                  "Professional websites for startups and companies.",
                ),

                WebsiteFeatureCard(
                  icon: Icons.shopping_cart,
                  title: "E-Commerce Website",
                  description:
                  "Online stores with payment gateway integration.",
                ),

                WebsiteFeatureCard(
                  icon: Icons.person,
                  title: "Portfolio Website",
                  description:
                  "Personal branding and portfolio websites.",
                ),

                WebsiteFeatureCard(
                  icon: Icons.school,
                  title: "College Website",
                  description:
                  "Educational institution websites and portals.",
                ),

                WebsiteFeatureCard(
                  icon: Icons.campaign,
                  title: "Landing Page",
                  description:
                  "High-converting marketing landing pages.",
                ),

                WebsiteFeatureCard(
                  icon: Icons.code,
                  title: "Custom Web App",
                  description:
                  "Enterprise-grade web applications.",
                ),
              ],
            ),

            const SizedBox(height: 100),

            // ================= TECHNOLOGIES =================

            _sectionTitle("Technologies We Use"),

            const SizedBox(height: 40),

            Wrap(
              spacing: 15,
              runSpacing: 15,
              alignment: WrapAlignment.center,
              children: const [

                TechChip("HTML"),
                TechChip("CSS"),
                TechChip("JavaScript"),
                TechChip("Angular"),
                TechChip("Flutter Web"),
                TechChip("ASP.NET Core"),
                TechChip("Firebase"),
                TechChip("MySQL"),
              ],
            ),

            const SizedBox(height: 100),

            // ================= PROCESS =================

            _sectionTitle("Development Process"),

            const SizedBox(height: 50),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: const [

                ProcessCard("1", "Requirement"),
                ProcessCard("2", "UI Design"),
                ProcessCard("3", "Development"),
                ProcessCard("4", "Testing"),
                ProcessCard("5", "Deployment"),
                ProcessCard("6", "Maintenance"),
              ],
            ),

            const SizedBox(height: 100),

            // ================= PACKAGES =================

            _sectionTitle("Website Packages"),

            const SizedBox(height: 50),

            Wrap(
              spacing: 25,
              runSpacing: 25,
              alignment: WrapAlignment.center,
              children: const [

                PackageCard(
                  title: "Starter",
                  price: "₹5,000+",
                  features: [
                    "5 Pages Website",
                    "Responsive Design",
                    "Contact Form",
                  ],
                ),

                PackageCard(
                  title: "Professional",
                  price: "₹15,000+",
                  features: [
                    "10+ Pages",
                    "Admin Panel",
                    "SEO Setup",
                  ],
                ),

                PackageCard(
                  title: "Enterprise",
                  price: "Custom",
                  features: [
                    "Custom Development",
                    "Payment Gateway",
                    "CRM Integration",
                  ],
                ),
              ],
            ),

            const SizedBox(height: 100),

            // ================= CTA =================

            Container(
              margin: const EdgeInsets.all(30),
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [

                  Text(
                    "Need a Professional Website?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Let's Build Your Online Presence",
                    textAlign: TextAlign.center,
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

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 40,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class WebsiteFeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const WebsiteFeatureCard({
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
            size: 55,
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
    return Chip(
      backgroundColor: const Color(0xFFFF6B6B),
      label: Text(title),
    );
  }
}

class ProcessCard extends StatelessWidget {
  final String step;
  final String title;

  const ProcessCard(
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
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [

          CircleAvatar(
            radius: 28,
            backgroundColor:
            const Color(0xFFFF6B6B),
            child: Text(step),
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

class PackageCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> features;

  const PackageCard({
    super.key,
    required this.title,
    required this.price,
    required this.features,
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

          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            price,
            style: GoogleFonts.poppins(
              fontSize: 32,
              color: const Color(0xFFFF6B6B),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ...features.map(
                (e) => Padding(
              padding:
              const EdgeInsets.symmetric(
                vertical: 5,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(e),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}