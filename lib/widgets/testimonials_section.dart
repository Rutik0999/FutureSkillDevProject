import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 100,
      ),
      child: Column(
        children: [

          Text(
            "What Our Interns Say",
            style: GoogleFonts.poppins(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            "Success stories from students who completed internships with us.",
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

              TestimonialCard(
                name: "Rahul Patil",
                college: "Computer Engineering",
                review:
                "The internship helped me gain practical Flutter development experience and improved my confidence.",
              ),

              TestimonialCard(
                name: "Priya Sharma",
                college: "Information Technology",
                review:
                "Working on live projects and receiving mentorship made a huge difference in my learning journey.",
              ),

              TestimonialCard(
                name: "Amit Jadhav",
                college: "Software Engineering",
                review:
                "Excellent guidance, real-world projects and a professional internship certificate.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TestimonialCard extends StatefulWidget {
  final String name;
  final String college;
  final String review;

  const TestimonialCard({
    super.key,
    required this.name,
    required this.college,
    required this.review,
  });

  @override
  State<TestimonialCard> createState() =>
      _TestimonialCardState();
}

class _TestimonialCardState
    extends State<TestimonialCard> {

  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          isHovered = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovered = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 300,
        ),
        width: 350,
        transform: Matrix4.identity()
          ..scale(isHovered ? 1.05 : 1.0),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 15,
              sigmaY: 15,
            ),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius:
                BorderRadius.circular(25),
                border: Border.all(
                  color: isHovered
                      ? const Color(0xFFFF6B6B)
                      : Colors.white10,
                ),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Row(
                    children: List.generate(
                      5,
                          (index) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    widget.review,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [

                      CircleAvatar(
                        radius: 25,
                        backgroundColor:
                        const Color(0xFFFF6B6B),
                        child: Text(
                          widget.name[0],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [

                            Text(
                              widget.name,
                              style:
                              GoogleFonts.poppins(
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            Text(
                              widget.college,
                              style:
                              GoogleFonts.poppins(
                                color:
                                Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 700.ms)
          .slideY(begin: 0.2),
    );
  }
}