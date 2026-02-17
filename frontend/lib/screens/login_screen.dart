import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'doctor_dashboard.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              
              // Hero Logo Transition
              Center(
                child: Hero(
                  tag: 'app_logo',
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppTheme.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryStart.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.favorite_rounded,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              
              Text(
                "Lifeline AI",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 32,
                  color: AppTheme.secondaryColor
                ),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3, end: 0),
              
              Text(
                "Advanced Medical Triage",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 16,
                  letterSpacing: 1.2
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 600.ms),

              const SizedBox(height: 60),

              // Glassmorphism Input
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Phone Number",
                    icon: Icon(Icons.phone_iphone, color: AppTheme.secondaryColor),
                    hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.2, end: 0),

              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context, 
                    MaterialPageRoute(builder: (_) => const DashboardScreen())
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Get Started"),
              ).animate().fadeIn(delay: 600.ms).scale(),

              const SizedBox(height: 24),
              
              TextButton(
                onPressed: () {}, 
                child: Text(
                  "Emergency Contact Only?", 
                  style: GoogleFonts.inter(color: Colors.grey),
                )
              ).animate().fadeIn(delay: 800.ms),

              const SizedBox(height: 16),

              // Doctor Portal Access
              TextButton.icon(
                onPressed: () {
                   Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => const DoctorDashboardScreen())
                  );
                }, 
                icon: const Icon(Icons.medical_services_outlined, size: 18, color: Colors.blueAccent),
                label: Text(
                  "Doctor Portal", 
                  style: GoogleFonts.expletusSans( // Fallback if Exo 2 not loaded, using similar or Poppins
                    color: Colors.blueAccent, 
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0
                  ),
                )
              ).animate().fadeIn(delay: 1000.ms),
            ],
          ),
        ),
      ),
    );
  }
}
