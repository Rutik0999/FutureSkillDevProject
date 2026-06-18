import 'package:flutter/material.dart';

import '../screens/auth/login_page.dart';

class MobileDrawer extends StatelessWidget {
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey internshipKey;
  final GlobalKey contactKey;

  const MobileDrawer({
    super.key,
    required this.heroKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.internshipKey,
    required this.contactKey,
  });

  void _scrollToSection(
      BuildContext context,
      GlobalKey key,
      ) {
    Navigator.pop(context);

    Future.delayed(
      const Duration(milliseconds: 250),
          () {
        final sectionContext =
            key.currentContext;

        if (sectionContext != null) {
          Scrollable.ensureVisible(
            sectionContext,
            duration: const Duration(
              milliseconds: 800,
            ),
            curve: Curves.easeInOut,
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.symmetric(
                vertical: 30,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFFFF6B6B),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.code,
                    color: Colors.white,
                    size: 45,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "FUTURESKILL",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                children: [

                  ListTile(
                    leading:
                    const Icon(Icons.home),
                    title:
                    const Text("Home"),
                    onTap: () {
                      _scrollToSection(
                        context,
                        heroKey,
                      );
                    },
                  ),

                  ListTile(
                    leading:
                    const Icon(Icons.info),
                    title:
                    const Text("About"),
                    onTap: () {
                      _scrollToSection(
                        context,
                        aboutKey,
                      );
                    },
                  ),

                  ListTile(
                    leading:
                    const Icon(Icons.work),
                    title: const Text(
                        "Services"),
                    onTap: () {
                      _scrollToSection(
                        context,
                        servicesKey,
                      );
                    },
                  ),

                  ListTile(
                    leading: const Icon(
                        Icons.school),
                    title: const Text(
                        "Internships"),
                    onTap: () {
                      _scrollToSection(
                        context,
                        internshipKey,
                      );
                    },
                  ),

                  ListTile(
                    leading: const Icon(
                        Icons.contact_mail),
                    title: const Text(
                        "Contact"),
                    onTap: () {
                      _scrollToSection(
                        context,
                        contactKey,
                      );
                    },
                  ),

                  const Divider(),

                  ListTile(
                    leading:
                    const Icon(Icons.login),
                    title:
                    const Text("Login"),
                    onTap: () {
                      Navigator.pop(
                          context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const LoginPage(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.rocket_launch,
                      color:
                      Color(0xFFFF6B6B),
                    ),
                    title: const Text(
                      "Get Started",
                    ),
                    onTap: () {
                      _scrollToSection(
                        context,
                        contactKey,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}