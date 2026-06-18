import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CertificatePage extends StatelessWidget {
  const CertificatePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text(
          "Certificates",
        ),
        backgroundColor:
        const Color(0xFF111827),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Text(
              "My Certificates",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            _certificateCard(
              title:
              "Internship Offer Letter",
              status:
              "Available",
              color:
              Colors.green,
              icon:
              Icons.description,
            ),

            const SizedBox(height: 20),

            _certificateCard(
              title:
              "Internship Completion Certificate",
              status:
              "Pending",
              color:
              Colors.orange,
              icon:
              Icons.workspace_premium,
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(
                25,
              ),
              decoration: BoxDecoration(
                color:
                const Color(0xFF1E293B),
                borderRadius:
                BorderRadius.circular(
                  20,
                ),
              ),
              child: Column(
                children: [

                  const Icon(
                    Icons.verified,
                    color:
                    Colors.green,
                    size: 70,
                  ),

                  const SizedBox(
                      height: 15),

                  Text(
                    "Certificate Verification ID",
                    style:
                    GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  const SelectableText(
                    "FSD-INT-2026-001",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _certificateCard({
    required String title,
    required String status,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:
        const Color(0xFF1E293B),
        borderRadius:
        BorderRadius.circular(
          20,
        ),
      ),
      child: Row(
        children: [

          Icon(
            icon,
            color: color,
            size: 50,
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style:
                  const TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 5),

                Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton.icon(
            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              const Color(
                0xFFFF6B6B,
              ),
            ),
            onPressed: () {},
            icon: const Icon(
              Icons.download,
              color: Colors.white,
            ),
            label: const Text(
              "Download",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}