import 'package:flutter/material.dart';

import '../../widgets/about_section.dart';
import '../../widgets/contact_section.dart';
import '../../widgets/footer_section.dart';
import '../../widgets/hero_section.dart';
import '../../widgets/internship_section.dart';
import '../../widgets/mobile_drawer.dart';
import '../../widgets/premium_navbar.dart';
import '../../widgets/services_section.dart';
import '../../widgets/stats_section.dart';
import '../../widgets/testimonials_section.dart';
import '../../widgets/why_choose_us_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final ScrollController scrollController =
  ScrollController();

  final GlobalKey heroKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey servicesKey = GlobalKey();
  final GlobalKey internshipKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;

    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(
          milliseconds: 800,
        ),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: MobileDrawer(
        heroKey: heroKey,
        aboutKey: aboutKey,
        servicesKey: servicesKey,
        internshipKey: internshipKey,
        contactKey: contactKey,
      ),

      body: SafeArea(
        child: Stack(
          children: [

            SingleChildScrollView(
              controller: scrollController,
              physics:
              const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.stretch,
                children: [

                  const SizedBox(height: 80),

                  Container(
                    key: heroKey,
                    child: HeroSection(
                      servicesKey: servicesKey,
                    ),
                  ),

                  const StatsSection(),

                  Container(
                    key: aboutKey,
                    child: const AboutSection(),
                  ),

                  const WhyChooseUsSection(),

                  Container(
                    key: servicesKey,
                    child: const ServicesSection(),
                  ),

                  Container(
                    key: internshipKey,
                    child: const InternshipSection(),
                  ),

                  const TestimonialsSection(),

                  Container(
                    key: contactKey,
                    child: const ContactSection(),
                  ),

                  const FooterSection(),
                ],
              ),
            ),

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: PremiumNavbar(
                heroKey: heroKey,
                aboutKey: aboutKey,
                servicesKey: servicesKey,
                internshipKey: internshipKey,
                contactKey: contactKey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}