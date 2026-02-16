import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/pulse_button.dart';
import 'triage_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          // Background Gradient Circles
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryEnd.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.secondaryColor.withOpacity(0.05),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  // Glassmorphism Header
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=33'),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Good Morning,",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Text(
                              "Sarah Johnson",
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20),
                            ),
                          ],
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.notifications_none_rounded),
                          onPressed: () {},
                          color: AppTheme.secondaryColor,
                        )
                      ],
                    ),
                  ).animate().fadeIn().slideY(begin: -0.5, end: 0),

                  const Spacer(),

                  // Centerpiece: Pulse Button
                  Center(
                    child: PulseButton(
                      onPressed: () {
                         Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (_) => const TriageScreen())
                        );
                      },
                    ),
                  ).animate().fadeIn(duration: 800.ms).scale(delay: 200.ms),

                  const Spacer(),
                  
                  Text(
                    "Health Status", 
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18)
                  ).animate().fadeIn().slideX(),
                  
                  const SizedBox(height: 16),

                  // Staggered Cards
                  SizedBox(
                    height: 140,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      children: [
                        _buildHealthCard(
                          context, 
                          "Heart Rate", 
                          "72", 
                          "bpm", 
                          Icons.favorite_rounded, 
                          Colors.redAccent
                        ),
                        _buildHealthCard(
                          context, 
                          "Blood Type", 
                          "O+", 
                          "", 
                          Icons.bloodtype_rounded, 
                          Colors.purpleAccent
                        ),
                        _buildHealthCard(
                          context, 
                          "Weight", 
                          "68", 
                          "kg", 
                          Icons.monitor_weight_rounded, 
                          Colors.blueAccent
                        ),
                      ].animate(interval: 100.ms).fadeIn().slideX(begin: 0.2, end: 0),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthCard(BuildContext context, String title, String value, String unit, IconData icon, Color color) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Row(
                children: [
                  Text(unit, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
                  const SizedBox(width: 4),
                  Text(title, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
