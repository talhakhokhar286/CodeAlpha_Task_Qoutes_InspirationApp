// import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qoutes_inspiration_app/Screens/Main_Homescreen.dart';

// Artificial categories list (error free)
final List<Map<String, dynamic>> categories = [
  {
    "name": "Motivation",
    "icon": "💪",
    "colors": [0xFF8B5CF6, 0xFF6366F1], // purple-blue
  },
  {
    "name": "Success",
    "icon": "🏆",
    "colors": [0xFFF59E0B, 0xFFEF4444], // orange-red
  },
  {
    "name": "Life",
    "icon": "🌱",
    "colors": [0xFF10B981, 0xFF34D399], // green shades
  },
  {
    "name": "Wisdom",
    "icon": "📘",
    "colors": [0xFF3B82F6, 0xFF60A5FA], // blue shades
  },
  {
    "name": "Happiness",
    "icon": "😊",
    "colors": [0xFFFFB703, 0xFFFB8500], // yellow-orange
  },
  {
    "name": "Love",
    "icon": "❤️",
    "colors": [0xFFE11D48, 0xFFFB7185], // red-pink
  },
];

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFCE7F3), Color(0xFFE0E7FF), Color(0xFFF3E8FF)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        padding: const EdgeInsets.all(36),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.shade200,
                              blurRadius: 25,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.format_quote_rounded,
                          size: 72,
                          color: Colors.white,
                        ),
                      ).animate().scale(
                        duration: 800.ms,
                        curve: Curves.elasticOut,
                      ),

                      const SizedBox(height: 48),

                      // Title
                      Text(
                            "Welcome to Daily Inspiration",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade900,
                              height: 1.3,
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 300.ms, duration: 800.ms)
                          .slideY(begin: 0.3, end: 0),

                      const SizedBox(height: 20),

                      // Subtitle
                      Text(
                            "Discover wisdom from great minds.\nFind motivation, success tips, and life lessons across 10+ categories.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                              height: 1.6,
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 600.ms, duration: 800.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 40),

                      // Categories Preview Chips
                      Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: categories.map((category) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(
                                        category["colors"][0],
                                      ).withOpacity(0.15),
                                      Color(
                                        category["colors"][1],
                                      ).withOpacity(0.15),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Color(
                                      category["colors"][0],
                                    ).withOpacity(0.3),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      category["icon"],
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      category["name"],
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          )
                          .animate()
                          .fadeIn(delay: 900.ms, duration: 800.ms)
                          .slideY(begin: 0.3, end: 0),
                    ],
                  ),
                ),

                // Button (abhi navigation ke bina sirf UI ke liye)
                SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Navigate to the main screen (abhi ke liye sirf UI)
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MainScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8B5CF6),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 6,
                        ),
                        child: Text(
                          "Start Exploring Quotes",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 1200.ms, duration: 800.ms)
                    .slideY(begin: 0.5, end: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
