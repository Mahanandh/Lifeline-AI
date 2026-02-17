import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class QueueScreen extends StatelessWidget {
  final int riskScore;
  final int waitTime;

  const QueueScreen({super.key, this.riskScore = 85, this.waitTime = 12});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827), // Dark Mode Background
      body: Stack(
        children: [
          // Ambient Background Glow
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryStart.withOpacity(0.1),
                boxShadow: [
                  BoxShadow(color: AppTheme.primaryStart.withOpacity(0.2), blurRadius: 100, spreadRadius: 50)
                ]
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column( 
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      "AI Analysis Complete",
                      style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ).animate().fadeIn().slideY(begin: -1.0, end: 0),
                    
                    const SizedBox(height: 60),

                    // Circular Progress Indicator
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: riskScore / 100),
                      duration: const Duration(seconds: 2),
                      curve: Curves.easeOutExpo,
                      builder: (context, value, child) {
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 280,
                              height: 280,
                              child: CircularProgressIndicator(
                                value: value,
                                strokeWidth: 20,
                                backgroundColor: Colors.white10,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color.lerp(Colors.green, AppTheme.primaryStart, value)!
                                ),
                                strokeCap: StrokeCap.round,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "${(value * 100).toInt()}%",
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 64,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Risk Score",
                                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 16),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 60),

                    // Wait Time (Fades in after Score)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           const Icon(Icons.access_time_filled, color: Colors.white70, size: 32),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.end,
                             children: [
                               Text("Estimated Wait", style: GoogleFonts.inter(color: Colors.white54)),
                               Text(
                                 "$waitTime Mins",
                                 style: GoogleFonts.poppins(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                               ),
                             ],
                           )
                        ],
                      ),
                    ).animate().fadeIn(delay: 2000.ms).slideY(begin: 0.5, end: 0),

                    const SizedBox(height: 48),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.popUntil(context, (route) => route.isFirst);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text("Return to Home"),
                      ),
                    ).animate().fadeIn(delay: 2500.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
