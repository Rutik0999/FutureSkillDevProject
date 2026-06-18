import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:com_web/screens/internship/internship_registration_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class HeroSection extends StatelessWidget {
  final GlobalKey servicesKey;

  const HeroSection({
    super.key,
    required this.servicesKey,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF050816),
            Color(0xFF0F172A),
            Color(0xFF111827),
          ],
        ),
      ),
      child: width > 1000
          ? _DesktopHero(
        servicesKey: servicesKey,
      )
          : _MobileHero(
        servicesKey: servicesKey,
      ),
    );
  }
}

class _DesktopHero extends StatelessWidget {
  final GlobalKey servicesKey;

  const _DesktopHero({
    required this.servicesKey,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: SizedBox(
        height: 800,
        child: Padding(
        padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 50,
    ),
    child: Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [

            /// LEFT SIDE
            Expanded(
              flex: 6,
              child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFFFF6B6B,
                      ).withOpacity(0.15),
                      borderRadius:
                      BorderRadius.circular(50),
                    ),
                    child: Text(
                      "🚀 Future Ready Technology Company",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "Build Your Career With",
                    style: GoogleFonts.poppins(
                      fontSize: 26,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "FUTURESKILL\nDEVELOPERS LLP",
                    style: GoogleFonts.poppins(
                      fontSize: 68,
                      fontWeight:
                      FontWeight.bold,
                      height: 1.1,
                    ),
                  )
                      .animate()
                      .fadeIn(
                    duration: 800.ms,
                  )
                      .slideX(begin: -0.2),

                  const SizedBox(height: 25),

                  SizedBox(
                    height: 50,
                    child: AnimatedTextKit(
                      repeatForever: true,
                      animatedTexts: [

                        TypewriterAnimatedText(
                          "Flutter Development",
                          speed: const Duration(
                            milliseconds: 70,
                          ),
                          textStyle:
                          GoogleFonts.poppins(
                            fontSize: 30,
                            color:
                            const Color(
                              0xFFFF6B6B,
                            ),
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        TypewriterAnimatedText(
                          "Java Full Stack",
                          speed: const Duration(
                            milliseconds: 70,
                          ),
                          textStyle:
                          GoogleFonts.poppins(
                            fontSize: 30,
                            color:
                            const Color(
                              0xFFFF6B6B,
                            ),
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        TypewriterAnimatedText(
                          "Industry Internships",
                          speed: const Duration(
                            milliseconds: 70,
                          ),
                          textStyle:
                          GoogleFonts.poppins(
                            fontSize: 30,
                            color:
                            const Color(
                              0xFFFF6B6B,
                            ),
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: 650,
                    child: Text(
                      "Join FUTURESKILL DEVELOPERS LLP and gain real-world experience through internships, live projects, mentorship, and industry-focused training.",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.white70,
                        height: 1.8,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Wrap(
                    spacing: 20,
                    runSpacing: 15,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B6B),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 35,
                            vertical: 22,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              const InternshipRegistrationPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Apply Internship",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 35,
                            vertical: 22,
                          ),
                          side: const BorderSide(
                            color: Colors.white24,
                          ),
                        ),
                        onPressed: () {
                          if (servicesKey.currentContext != null) {
                            Scrollable.ensureVisible(
                              servicesKey.currentContext!,
                              duration: const Duration(milliseconds: 800),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: const Text(
                          "Explore Services",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                 const Wrap(
                    children: [

                      _MiniStat(
                        value: "500+",
                        title: "Students",
                      ),

                      SizedBox(width: 50),

                      _MiniStat(
                        value: "50+",
                        title: "Projects",
                      ),

                      SizedBox(width: 50),

                      _MiniStat(
                        value: "10+",
                        title: "Domains",
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ),

            /// RIGHT SIDE
            Expanded(
              flex: 5,
              child: Stack(
                alignment: Alignment.center,
                children: [

                  Container(
                    width: 450,
                    height: 450,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(
                        0xFFFF6B6B,
                      ).withOpacity(0.08),
                    ),
                  ),

                  Lottie.asset(
                    "assets/animations/Devloper.json",
                    height: 550,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
        ),
    );
  }
}

class _MobileHero extends StatelessWidget {
  final GlobalKey servicesKey;

  const _MobileHero({
    required this.servicesKey,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 60,
      ),
      child: Column(
        children: [

          Lottie.asset(
            "assets/animations/developer.json",
            height: 250,
          ),

          const SizedBox(height: 25),

          Text(
            "FUTURESKILL DEVELOPERS LLP",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          AnimatedTextKit(
            repeatForever: true,
            animatedTexts: [

              TypewriterAnimatedText(
                "Flutter Development",
                textStyle:
                GoogleFonts.poppins(
                  color: const Color(
                    0xFFFF6B6B,
                  ),
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              TypewriterAnimatedText(
                "Java Full Stack",
                textStyle:
                GoogleFonts.poppins(
                  color: const Color(
                    0xFFFF6B6B,
                  ),
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              TypewriterAnimatedText(
                "Industry Internships",
                textStyle:
                GoogleFonts.poppins(
                  color: const Color(
                    0xFFFF6B6B,
                  ),
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            "Learn. Build. Grow. Launch your career with real-world internships and live projects.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              height: 1.7,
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
                "Apply Internship",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 35),

          const Wrap(
            alignment: WrapAlignment.center,
            spacing: 25,
            runSpacing: 25,
            children: [

              _MiniStat(
                value: "500+",
                title: "Students",
              ),

              _MiniStat(
                value: "50+",
                title: "Projects",
              ),

              _MiniStat(
                value: "10+",
                title: "Domains",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value;
  final String title;

  const _MiniStat({
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: const Color(
              0xFFFF6B6B,
            ),
          ),
        ),

        const SizedBox(height: 5),

        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}