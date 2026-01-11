// ignore_for_file: deprecated_member_use

import 'dart:ui'; // Required for ImageFilter
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/widgets/gyaan.dart';
import 'package:portfolio/widgets/tickertape.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Crucial for glass effect: lets body extend behind the nav bar
      extendBody: true,
      extendBodyBehindAppBar: true,

      backgroundColor: const Color.fromARGB(255, 51, 18, 110),

      // 2. The Main Body Content
      body: SafeArea(
        child: SingleChildScrollView(
          child: SafeArea(
            // We set bottom: false so the body content isn't cut off
            // before reaching the bottom glass bar area
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Top Left Text ---
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "Hey I'm Mohit Sasmal 👋",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                // --- Centered Avatar with Glow ---
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Glow Effect
                      ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      // Avatar Image
                      SizedBox(
                        height: 250,
                        width: 250,
                        child: Image.asset(
                          'assets/images/me.jpg', // Ensure this path is correct in your pubspec.yaml
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // --- Animated Typewriter Text ---
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "I am a",
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 2),
                      DefaultTextStyle(
                        style: GoogleFonts.poppins(
                          fontSize: 40.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        child: AnimatedTextKit(
                          repeatForever: true,
                          isRepeatingAnimation: true,
                          pause: const Duration(milliseconds: 1000),
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'Technical Analyst',
                              speed: const Duration(milliseconds: 100),
                              cursor: '|',
                            ),
                            TypewriterAnimatedText(
                              'UI/UX Designer',
                              speed: const Duration(milliseconds: 100),
                              cursor: '|',
                            ),
                            TypewriterAnimatedText(
                              'React Native Dev',
                              speed: const Duration(milliseconds: 100),
                              cursor: '|',
                            ),
                            TypewriterAnimatedText(
                              'Flutter Expert',
                              speed: const Duration(milliseconds: 100),
                              cursor: '|',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "I'm a Flutter Application Developer with 3+ years of experience. Also I draft Government and Public Policies for MeitY. Accordingly I'm a UI/UX Designer in Figma. Also out of curiosity I'm a Finance and Risk Management Analyst and a NiftyBank Audit analyst.",
                    style: GoogleFonts.poppins(
                      fontSize: 15.5, // Slightly adjusted for better fit
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      height: 1.5, // Better line height for readability
                    ),
                  ),
                ),
                TechnologiesTicker(),
                DesignerQuoteWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
