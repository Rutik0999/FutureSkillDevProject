import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 80,
      ),
      child: Column(
        children: [

          Text(
            "Our Achievements",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Empowering students through innovation and technology.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 25,
            runSpacing: 25,
            alignment: WrapAlignment.center,
            children: const [

              AnimatedStatCard(
                value: "500+",
                title: "Students Trained",
                icon: Icons.school,
              ),

              AnimatedStatCard(
                value: "50+",
                title: "Projects Completed",
                icon: Icons.code,
              ),

              AnimatedStatCard(
                value: "10+",
                title: "Internship Domains",
                icon: Icons.work,
              ),

              AnimatedStatCard(
                value: "95%",
                title: "Stud Success Rate",
                icon: Icons.trending_up,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AnimatedStatCard extends StatefulWidget {
  final String value;
  final String title;
  final IconData icon;

  const AnimatedStatCard({
    super.key,
    required this.value,
    required this.title,
    required this.icon,
  });

  @override
  State<AnimatedStatCard> createState() =>
      _AnimatedStatCardState();
}

class _AnimatedStatCardState
    extends State<AnimatedStatCard> {

  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => isHovered = true);
      },
      onExit: (_) {
        setState(() => isHovered = false);
      },
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 300,
        ),
        width: 270,
        height: 240,
        transform: Matrix4.identity()
          ..scale(isHovered ? 1.05 : 1.0),

        child: Stack(
          children: [

            // Glow Effect

            if (isHovered)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(
                          0xFFFF6B6B,
                        ).withOpacity(0.35),
                        blurRadius: 20,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),

            ClipRRect(
              borderRadius:
              BorderRadius.circular(25),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 15,
                  sigmaY: 15,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.06),
                    borderRadius:
                    BorderRadius.circular(
                      25,
                    ),
                    border: Border.all(
                      color: Colors.white10,
                    ),
                  ),
                  padding:
                  const EdgeInsets.all(25),
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [

                      Container(
                        width: 70,
                        height: 70,
                        decoration:
                        const BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                          Color(0xFFFF6B6B),
                        ),
                        child: Icon(
                          widget.icon,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        widget.value,
                        style:
                        GoogleFonts.poppins(
                          fontSize: 38,
                          fontWeight:
                          FontWeight.bold,
                          color:
                          const Color(
                            0xFFFF6B6B,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        widget.title,
                        textAlign:
                        TextAlign.center,
                        style:
                        GoogleFonts.poppins(
                          fontSize: 16,
                          color:
                          Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(duration: 800.ms)
          .slideY(begin: 0.2),
    );
  }
}