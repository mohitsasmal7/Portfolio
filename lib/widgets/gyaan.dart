import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DesignerQuoteWidget extends StatelessWidget {
  const DesignerQuoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the purple color from the image
    final Color highlightColor = const Color(0xFF8B5CF6); 

    return Container(
      color: Colors.transparent, // Transparent background as requested
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Top small text
          Text(
            "A Developer who",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          ),
          
          const SizedBox(height: 4),

          // 2. Large "Judges a book"
          Text(
            "Judges a book",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 48, // Adjust size as needed
              fontWeight: FontWeight.w700,
              height: 1.1, // Tighter line height
            ),
          ),

          // 3. Row for "by its cover..." with the styled word
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "by its ",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
              // The Stack handles the text "cover" and the oval ring behind it
              Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // The Sketchy Oval Ring
                  Positioned(
                    // Slight tweaks to center the ring perfectly around the text
                    left: -5,
                    right: -5,
                    top: 2,
                    bottom: 0,
                    child: Transform.rotate(
                      angle: -0.05, // Slight tilt to match image
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100), // Oval shape
                          border: Border.all(
                            color: Colors.white.withOpacity(0.8),
                            width: 1.5, // Thin sketchy line
                          ),
                        ),
                      ),
                    ),
                  ),
                  // The Highlighted Text
                  Text(
                    "cover",
                    style: GoogleFonts.poppins(
                      color: highlightColor,
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
              Text(
                "...",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 4. Bottom subtitle text
          Text(
            "Because if the cover does not impress you what else can?",
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 15,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }
}