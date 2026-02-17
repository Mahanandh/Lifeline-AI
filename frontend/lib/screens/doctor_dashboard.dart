import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class DoctorDashboardScreen extends StatefulWidget {
  const DoctorDashboardScreen({super.key});

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Dark Navy Gradient Background
    const backgroundGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
    );

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: backgroundGradient),
        child: Row(
          children: [
            // 1. Navigation Rail
            NavigationRail(
              backgroundColor: Colors.black.withOpacity(0.2),
              selectedIndex: _selectedIndex,
              onDestinationSelected: (int index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              labelType: NavigationRailLabelType.all,
              selectedLabelTextStyle: GoogleFonts.poppins(color: Colors.white, fontSize: 12),
              unselectedLabelTextStyle: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined, color: Colors.white54),
                  selectedIcon: Icon(Icons.dashboard, color: Colors.tealAccent),
                  label: Text('Dashboard'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.people_outline, color: Colors.white54),
                  selectedIcon: Icon(Icons.people, color: Colors.tealAccent),
                  label: Text('Patients'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.analytics_outlined, color: Colors.white54),
                  selectedIcon: Icon(Icons.analytics, color: Colors.tealAccent),
                  label: Text('Analytics'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.settings_outlined, color: Colors.white54),
                  selectedIcon: Icon(Icons.settings, color: Colors.tealAccent),
                  label: Text('Settings'),
                ),
              ],
            ),

            // 2. Main Content Area (Live Triage Board)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Live Triage Board",
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ).animate().fadeIn().slideX(begin: -0.2, end: 0),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      "Real-time Patient Monitoring",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white54,
                      ),
                    ).animate().fadeIn(delay: 200.ms),

                    const SizedBox(height: 40),

                    // Glassmorphic Data Table Container
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.white.withOpacity(0.1)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 30,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: SingleChildScrollView( // Allow scrolling for table
                              child: _buildPatientTable(),
                            ),
                          ),
                        ),
                      ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientTable() {
    return DataTable(
      headingRowColor: MaterialStateProperty.all(Colors.white.withOpacity(0.1)),
      dataRowHeight: 80, // Taller rows for buttons
      columnSpacing: 24,
      columns: [
        _buildColumn("Patient ID"),
        _buildColumn("Vitals (HR / O2)"),
        _buildColumn("AI Score"),
        _buildColumn("Status"),
        _buildColumn("Actions"),
      ],
      rows: [
        _buildPatientRow("P-1024", "110 bpm / 88%", 92, "Evaluate", true),
        _buildPatientRow("P-1025", "72 bpm / 98%", 24, "Detailed", false),
        _buildPatientRow("P-1026", "85 bpm / 95%", 45, "Normal", false),
        _buildPatientRow("P-1027", "145 bpm / 91%", 88, "Evaluate", true),
        _buildPatientRow("P-1028", "65 bpm / 99%", 12, "Detailed", false),
      ],
    );
  }

  DataColumn _buildColumn(String title) {
    return DataColumn(
      label: Text(
        title.toUpperCase(),
        style: GoogleFonts.poppins(
          color: Colors.white70,
          fontWeight: FontWeight.w600,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  DataRow _buildPatientRow(String id, String vitals, int score, String status, bool isCritical) {
    return DataRow(
      color: MaterialStateProperty.resolveWith<Color?>((states) {
        // Subtle highlight for critical rows? Or handle via Container in cell?
        // DataTable row color affects the whole strip. 
        // Let's keep it transparent and use decoration on cells if needed, 
        // but explicit requirements asked for 'Highlight row with subtle Red pulsing glow'.
        // DataRow doesn't support BoxShadow directly easily without wrapping content.
        // We will fake the glow using the cell content or a background color.
        return Colors.transparent; 
      }),
      cells: [
        DataCell(
          Row(
            children: [
              if (isCritical)
                Container(
                  width: 8, height: 8,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: const BoxDecoration(
                    color: Colors.redAccent, 
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.redAccent, blurRadius: 10, spreadRadius: 2)]
                  ),
                ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(begin: const Offset(1,1), end: const Offset(1.5,1.5)),
                  
              Text(id, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        DataCell(
          Text(
            vitals,
            style: GoogleFonts.firaCode(
              color: isCritical ? Colors.redAccent : Colors.tealAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isCritical ? Colors.redAccent.withOpacity(0.2) : Colors.teal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: isCritical ? Colors.redAccent : Colors.teal),
              boxShadow: isCritical ? [
                   BoxShadow(color: Colors.redAccent.withOpacity(0.4), blurRadius: 20, spreadRadius: 1)
              ] : [],
            ),
            child: Text(
              "$score/100",
              style: GoogleFonts.firaCode(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ).animate(target: isCritical ? 1 : 0).shimmer(duration: 1500.ms, color: Colors.white54),
        ),
        DataCell(
          Text(status, style: GoogleFonts.poppins(color: Colors.white70)),
        ),
        DataCell(
          Row(
            children: [
              // ADMIT Button
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.greenAccent), // Green Neon Border
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  foregroundColor: Colors.greenAccent,
                ),
                child: Text("ADMIT", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              // Defer Button
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade600), // Grey Border
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  foregroundColor: Colors.grey.shade400,
                ),
                child: Text("Defer", style: GoogleFonts.poppins()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
