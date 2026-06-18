import 'package:com_web/firebase_options.dart';
import 'package:com_web/screens/splash_screen/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const FutureSkillApp());
}

class FutureSkillApp extends StatelessWidget {
  const FutureSkillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FUTURESKILL DEVELOPERS LLP',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050816),
        primaryColor: const Color(0xFFFF6B6B),
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF6B6B),
          secondary: Color(0xFFFF6B6B),
          surface: Color(0xFF111827),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}