import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class ApplicationSuccessPage extends StatelessWidget {
  final String applicationId;

  const ApplicationSuccessPage({
    super.key,
    required this.applicationId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 700,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              children: [

                Lottie.asset(
                  "assets/animations/success.json",
                  height: 250,
                ),

                const SizedBox(height: 20),

                Text(
                  "Application Submitted Successfully",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  "Thank you for applying for the internship program at FUTURESKILL DEVELOPERS LLP.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 40),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [

                      _infoRow(
                        "Application ID",
                        applicationId,
                      ),

                      const Divider(),

                      _infoRow(
                        "Internship Duration",
                        "3 Months",
                      ),

                      const Divider(),

                      _infoRow(
                        "Registration Fee",
                        "₹1500",
                      ),

                      const Divider(),

                      _infoRow(
                        "Payment Status",
                        "Pending",
                      ),

                      const Divider(),

                      _infoRow(
                        "Application Status",
                        "Under Review",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.15),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [

                      const Icon(
                        Icons.email,
                        color: Colors.green,
                        size: 40,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Confirmation Email",
                        style: GoogleFonts.poppins(
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "A confirmation email will be sent after verification of your application.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [

                    ElevatedButton.icon(
                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(
                          0xFFFF6B6B,
                        ),
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 30,
                          vertical: 18,
                        ),
                      ),
                      onPressed: () {

                        Navigator.popUntil(
                          context,
                              (route) =>
                          route.isFirst,
                        );
                      },
                      icon: const Icon(
                        Icons.home,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Back To Home",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),

                    OutlinedButton.icon(
                      style:
                      OutlinedButton.styleFrom(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 30,
                          vertical: 18,
                        ),
                      ),
                      onPressed: () {

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Receipt Download Coming Soon",
                            ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.download,
                      ),
                      label: const Text(
                        "Download Receipt",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(
      String title,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style:
              GoogleFonts.poppins(
                color:
                Colors.white70,
              ),
            ),
          ),

          Text(
            value,
            style:
            GoogleFonts.poppins(
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}