import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 100,
      ),
      child: Column(
        children: [

          Text(
            "Contact Us",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Let's discuss your internship, project, or business requirements.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 60),

          width > 1000
              ? const _DesktopContact()
              : const _MobileContact(),
        ],
      ),
    );
  }
}

class _DesktopContact extends StatelessWidget {
  const _DesktopContact();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Expanded(
          child: _contactInfoCard(),
        ),

        const SizedBox(width: 30),

        Expanded(
          flex: 2,
          child: _contactForm(),
        ),
      ],
    );
  }
}

class _MobileContact extends StatelessWidget {
  const _MobileContact();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        _contactInfoCard(),

        const SizedBox(height: 30),

        _contactForm(),
      ],
    );
  }
}

Widget _contactInfoCard() {
  return ClipRRect(
    borderRadius: BorderRadius.circular(25),
    child: BackdropFilter(
      filter: ImageFilter.blur(
        sigmaX: 15,
        sigmaY: 15,
      ),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius:
          BorderRadius.circular(25),
          border: Border.all(
            color: Colors.white10,
          ),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Text(
              "Get In Touch",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const ContactItem(
              icon: Icons.phone,
              title: "+91 9403729732/8669854705",
            ),

            const SizedBox(height: 20),

            const ContactItem(
              icon: Icons.email,
              title:
              "info@futureskilldevelopers.com",
            ),

            const SizedBox(height: 20),

            const ContactItem(
              icon: Icons.location_on,
              title:
              "Pune, Maharashtra, India",
            ),

            const SizedBox(height: 40),

            Text(
              "Follow Us",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                _socialButton(Icons.facebook),

                const SizedBox(width: 15),

                _socialButton(Icons.link),

                const SizedBox(width: 15),

                _socialButton(Icons.camera_alt),

                const SizedBox(width: 15),

                _socialButton(Icons.code),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _contactForm() {
  return ClipRRect(
    borderRadius: BorderRadius.circular(25),
    child: BackdropFilter(
      filter: ImageFilter.blur(
        sigmaX: 15,
        sigmaY: 15,
      ),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius:
          BorderRadius.circular(25),
          border: Border.all(
            color: Colors.white10,
          ),
        ),
        child: Column(
          children: [

            TextField(
              decoration: _inputDecoration(
                "Full Name",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              decoration: _inputDecoration(
                "Email Address",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              decoration: _inputDecoration(
                "Subject",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              maxLines: 5,
              decoration: _inputDecoration(
                "Message",
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                    0xFFFF6B6B,
                  ),
                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 18,
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Send Message",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

InputDecoration _inputDecoration(
    String hint,
    ) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Colors.white.withOpacity(0.05),
    border: OutlineInputBorder(
      borderRadius:
      BorderRadius.circular(15),
    ),
  );
}

Widget _socialButton(IconData icon) {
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

class ContactItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const ContactItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Icon(
          icon,
          color: const Color(0xFFFF6B6B),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Text(
            title,
            style: GoogleFonts.poppins(),
          ),
        ),
      ],
    );
  }
}