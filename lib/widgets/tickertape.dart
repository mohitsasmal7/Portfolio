// ignore_for_file: unused_local_variable

import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_icons/simple_icons.dart'; // Import for Brand Icons

// 1. The Data Model
class TechItem {
  final String name;
  final IconData icon;

  const TechItem(this.name, this.icon);
}

// 2. The Main Animated Widget (Must be Stateful for animation)
class TechnologiesTicker extends StatefulWidget {
  const TechnologiesTicker({super.key});

  @override
  State<TechnologiesTicker> createState() => _TechnologiesTickerState();
}

class _TechnologiesTickerState extends State<TechnologiesTicker> {
  late ScrollController _scrollController;
  Timer? _timer;
  
  // Configuration
  final double _scrollSpeed = 1.5; // Pixels per tick
  final Duration _tickDuration = const Duration(milliseconds: 30); // Smoothness

  // Define the Tech Stack
  final List<TechItem> _techStack = [
    const TechItem('React', SimpleIcons.react),
    const TechItem('Next.js', SimpleIcons.nextdotjs),
    const TechItem('Node.js', SimpleIcons.nodedotjs),
    const TechItem('Tailwind CSS', SimpleIcons.tailwindcss),
    const TechItem('Git', SimpleIcons.git),
    const TechItem('Flutter', SimpleIcons.flutter),
  ];

  @override
  void initState() {
    super.initState();
    // Start at a high offset to allow "infinite" scrolling illusion immediately
    _scrollController = ScrollController(initialScrollOffset: 1000.0);
    
    // Start the auto-scroll after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startScrolling();
    });
  }

  void _startScrolling() {
    _timer = Timer.periodic(_tickDuration, (timer) {
      if (_scrollController.hasClients) {
        // Calculate new position
        double maxScroll = _scrollController.position.maxScrollExtent;
        double currentScroll = _scrollController.offset;
        
        // If we reach the end (unlikely with infinite list), reset to avoid error
        // But for this implementation, we just keep adding speed
        _scrollController.jumpTo(currentScroll + _scrollSpeed);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title
         Padding(
          padding: EdgeInsets.symmetric(vertical: 20.0),
          child: Text(
            "Technologies I've Worked With",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,// Assuming you use Google Fonts
            ),
          ),
        ),
        
        // The Ticker Tape
        SizedBox(
          height: 100, // Constrain height
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(), // User can't swipe manually
            itemBuilder: (context, index) {
              // Infinite loop logic
              final item = _techStack[index % _techStack.length];
              
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: TechCard(item: item), // Calling the Stateless Widget
              );
            },
          ),
        ),
        SizedBox(height: 15,),
      ],
    );
  }
}

// 3. The Stateless Item Widget (Clean & Reusable)
class TechCard extends StatelessWidget {
  final TechItem item;

  const TechCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    // Define BorderRadius in one place for consistency
    final borderRadius = BorderRadius.circular(16);

    // ClipRRect ensures the blur effect doesn't leak outside rounded corners
    return ClipRRect(
      borderRadius: borderRadius,
      // BackdropFilter applies the blur to what's underneath
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0), // Adjust blur intensity
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            // Semi-transparent gradient for the "frosted" look
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.3), // Lighter top-left
                Colors.white.withOpacity(0.1), // More transparent bottom-right
              ],
            ),
            borderRadius: borderRadius,
            // Thin, semi-transparent white border to define edges
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
            // Subtle shadow for depth (optional, can remove if you want flat glass)
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 1,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              item.icon,
              size: 40,
              // Use a high-contrast color against the frosted glass
              color: Colors.white, 
              semanticLabel: item.name,
            ),
          ),
        ),
      ),
    );
  }
}