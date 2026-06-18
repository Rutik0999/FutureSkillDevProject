// // widgets/service_feature_card.dart
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class ServiceFeatureCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String description;
//
//   const ServiceFeatureCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.description,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 320,
//       padding: const EdgeInsets.all(25),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: Column(
//         children: [
//           Icon(
//             icon,
//             color: const Color(0xFFFF6B6B),
//             size: 50,
//           ),
//           const SizedBox(height: 20),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: GoogleFonts.poppins(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 15),
//           Text(
//             description,
//             textAlign: TextAlign.center,
//             style: GoogleFonts.poppins(
//               color: Colors.white70,
//               height: 1.7,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }