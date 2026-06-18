import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../screens/auth/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../screens/student/student_profile_page.dart';

class PremiumNavbar extends StatelessWidget {
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey internshipKey;
  final GlobalKey contactKey;

  const PremiumNavbar({
    super.key,
    required this.heroKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.internshipKey,
    required this.contactKey,
  });

  static void scrollToSection(GlobalKey key) {
    final context = key.currentContext;

    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.15),
            border: Border(
              bottom: BorderSide(color: Colors.white.withOpacity(0.08)),
            ),
          ),
          child:
              width > 900
                  ? DesktopNavbar(
                    heroKey: heroKey,
                    aboutKey: aboutKey,
                    servicesKey: servicesKey,
                    internshipKey: internshipKey,
                    contactKey: contactKey,
                  )
                  : const MobileNavbar(),
        ),
      ),
    );
  }
}

class DesktopNavbar extends StatelessWidget {
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey internshipKey;
  final GlobalKey contactKey;

  const DesktopNavbar({
    super.key,
    required this.heroKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.internshipKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            const Icon(Icons.code, color: Color(0xFFFF6B6B), size: 35),

            const SizedBox(width: 10),

            Text(
              "FUTURESKILL",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const Spacer(),

        _navButton(
          title: "Home",
          onTap: () {
            PremiumNavbar.scrollToSection(heroKey);
          },
        ),

        const SizedBox(width: 15),

        _navButton(
          title: "About",
          onTap: () {
            PremiumNavbar.scrollToSection(aboutKey);
          },
        ),

        const SizedBox(width: 15),

        _navButton(
          title: "Services",
          onTap: () {
            PremiumNavbar.scrollToSection(servicesKey);
          },
        ),

        const SizedBox(width: 15),

        _navButton(
          title: "Internships",
          onTap: () {
            PremiumNavbar.scrollToSection(internshipKey);
          },
        ),

        const SizedBox(width: 15),

        _navButton(
          title: "Contact",
          onTap: () {
            PremiumNavbar.scrollToSection(contactKey);
          },
        ),

        const SizedBox(width: 20),

        StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(strokeWidth: 2),
              );
            }

            final user = snapshot.data;

            if (user == null) {
              return OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 16,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
                child: const Text(
                  "Login",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            return PopupMenuButton<String>(
              color: const Color(0xFF1E293B),

              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B6B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.dashboard, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      "Dashboard",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              onSelected: (value) async {
                if (value == "profile") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProfilePage()),
                  );
                }

                if (value == "logout") {
                  try {
                    // Firebase logout
                    await FirebaseAuth.instance.signOut();

                    if (!context.mounted) return;

                    // Remove all previous pages and go to Login
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                      (route) => false,
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Logout Failed: $e")),
                    );
                  }
                }
              },

              itemBuilder:
                  (context) => const [
                    PopupMenuItem(
                      value: "profile",
                      child: Row(
                        children: [
                          Icon(Icons.person),
                          SizedBox(width: 10),
                          Text("My Profile"),
                        ],
                      ),
                    ),

                    PopupMenuDivider(),

                    PopupMenuItem(
                      value: "logout",
                      child: Row(
                        children: [
                          Icon(Icons.logout, color: Colors.red),
                          SizedBox(width: 10),
                          Text("Logout", style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
            );
          },
        ),

        const SizedBox(width: 12),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B6B),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            PremiumNavbar.scrollToSection(contactKey);
          },
          child: const Text(
            "Get Started",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class MobileNavbar extends StatelessWidget {
  const MobileNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.code, color: Color(0xFFFF6B6B), size: 32),

        const SizedBox(width: 10),

        Text(
          "FUTURESKILL",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
        ),

        const Spacer(),

        Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
              icon: const Icon(Icons.menu, color: Colors.white),
            );
          },
        ),
      ],
    );
  }
}

Widget _navButton({required String title, required VoidCallback onTap}) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
    ),
    onPressed: onTap,
    child: Text(
      title,
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
