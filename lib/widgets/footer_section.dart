import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 40,
        vertical: 60,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF0A0F1C),
      ),
      child: Column(
        children: [

          width > 1000
              ? const _DesktopFooter()
              : const _MobileFooter(),

          const SizedBox(height: 40),

          const Divider(
            color: Colors.white12,
          ),

          const SizedBox(height: 20),

          Text(
            "© 2026 FUTURESKILL DEVELOPERS LLP. All Rights Reserved.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white60,
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopFooter extends StatelessWidget {
  const _DesktopFooter();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [

        Expanded(
          flex: 2,
          child: _companyInfo(),
        ),

        Expanded(
          child: _linkColumn(
            "Quick Links",
            [
              "Home",
              "About",
              "Services",
              "Contact",
            ],
          ),
        ),

        Expanded(
          child: _linkColumn(
            "Internships",
            [
              "Flutter",
              "Java",
              "AI",
              "Web Development",
            ],
          ),
        ),

        Expanded(
          child: _linkColumn(
            "Services",
            [
              "Website Development",
              "Mobile Apps",
              "UI/UX Design",
              "Backend APIs",
            ],
          ),
        ),
      ],
    );
  }
}

class _MobileFooter extends StatelessWidget {
  const _MobileFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        _companyInfo(),

        const SizedBox(height: 30),

        _linkColumn(
          "Quick Links",
          [
            "Home",
            "About",
            "Services",
            "Contact",
          ],
        ),

        const SizedBox(height: 30),

        _linkColumn(
          "Internships",
          [
            "Flutter",
            "Java",
            "AI",
            "Web Development",
          ],
        ),

        const SizedBox(height: 30),

        _linkColumn(
          "Services",
          [
            "Website Development",
            "Mobile Apps",
            "UI/UX Design",
            "Backend APIs",
          ],
        ),
      ],
    );
  }
}

Widget _companyInfo() {
  return Column(
    crossAxisAlignment:
    CrossAxisAlignment.start,
    children: [

      Row(
        children: [

          const Icon(
            Icons.code,
            color: Color(0xFFFF6B6B),
            size: 35,
          ),

          const SizedBox(width: 10),

          Text(
            "FUTURESKILL\nDEVELOPERS LLP",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),

      const SizedBox(height: 20),

      Text(
        "Empowering future developers through internships, live projects, and industry-focused training.",
        style: GoogleFonts.poppins(
          color: Colors.white70,
          height: 1.8,
        ),
      ),

      const SizedBox(height: 25),

      Row(
        children: [

          _socialIcon(Icons.facebook),

          const SizedBox(width: 12),

          _socialIcon(Icons.camera_alt),

          const SizedBox(width: 12),

          _socialIcon(Icons.link),

          const SizedBox(width: 12),

          _socialIcon(Icons.code),
        ],
      ),
    ],
  );
}

Widget _linkColumn(
    String title,
    List<String> links,
    ) {
  return Column(
    crossAxisAlignment:
    CrossAxisAlignment.start,
    children: [

      Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),

      const SizedBox(height: 20),

      ...links.map(
            (link) => Padding(
          padding: const EdgeInsets.only(
            bottom: 12,
          ),
          child: Text(
            link,
            style: GoogleFonts.poppins(
              color: Colors.white70,
            ),
          ),
        ),
      ),
    ],
  );
}

Widget _socialIcon(IconData icon) {
  return Container(
    width: 45,
    height: 45,
    decoration: BoxDecoration(
      color: const Color(0xFFFF6B6B),
      borderRadius:
      BorderRadius.circular(12),
    ),
    child: Icon(
      icon,
      color: Colors.white,
    ),
  );
}