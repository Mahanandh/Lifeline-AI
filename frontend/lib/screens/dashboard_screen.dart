import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/glass_card.dart';
import '../widgets/pulse_button.dart';
import '../widgets/bottom_nav_bar.dart';
import 'triage_screen.dart';
import 'map_screen.dart';
import 'health_passport_screen.dart';
import 'doctor_dashboard.dart';
import 'queue_screen.dart';
import '../widgets/wellness_gauge.dart';
import '../widgets/habit_chip.dart';
import '../providers/wellness_provider.dart';

/// Dashboard — Patient home hub with health stats, SOS pulse button,
/// quick actions grid, and glassmorphic bottom navigation.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;
  final _wellness = WellnessProvider();

  @override
  void dispose() {
    _wellness.dispose();
    super.dispose();
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 0. Base Gradient (Fix for transparent SVG)
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.darkNavyGradient,
            ),
          ),
          
          // 1. Mesh Orbs (Premium Depth)
          _buildMeshOrbs(MediaQuery.of(context).size),
          
          // 2. Background SVG (Noise Texture)
          Positioned.fill(
            child: SvgPicture.network(
              'https://grainy-gradients.vercel.app/noise.svg',
              fit: BoxFit.cover,
              placeholderBuilder: (context) => const SizedBox.shrink(),
            ),
          ),
          
          // 2. Main Dashboard UI
          SafeArea(
            child: IndexedStack(
              index: _navIndex,
              children: [
                _buildHomeTab(),
                const MapScreen(),
                const HealthPassportScreen(),
                const DoctorDashboard(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: GlassBottomNavBar(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        items: const [
          GlassNavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: 'Home',
          ),
          GlassNavItem(
            icon: Icons.map_outlined,
            activeIcon: Icons.map,
            label: 'Map',
          ),
          GlassNavItem(
            icon: Icons.badge_outlined,
            activeIcon: Icons.badge,
            label: 'ID Card',
          ),
          GlassNavItem(
            icon: Icons.medical_services_outlined,
            activeIcon: Icons.medical_services,
            label: 'Doctor',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Greeting header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _greeting,
                      style: AppTypography.labelWhite,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Patient Dashboard',
                      style: AppTypography.headingWhiteMd,
                    ),
                  ],
                ),
              ),
              // Notification bell
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Stack(
                  children: [
                    const Icon(Icons.notifications_outlined,
                        color: Colors.white60, size: 22),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.critical,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
              .animate()
              .fadeIn(duration: 500.ms)
              .slideX(begin: -0.05),

          const SizedBox(height: 28),

          // Wellness Gauge Section
          // Wellness Gauge Section
          Container(
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05), // Glassmorphism
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: AnimatedBuilder(
              animation: _wellness,
              builder: (context, _) {
                return Column(
                  children: [
                    Text(
                      "Daily Wellness Score",
                      style: AppTypography.labelWhite.copyWith(
                        color: Colors.white70,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    WellnessGauge(
                      score: _wellness.score,
                      size: 220, // Slightly reduced for better spacing
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Habit Chips (Expanded for perfect alignment)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: HabitChip(
                                label: 'Meds',
                                icon: FontAwesomeIcons.pills,
                                isActive: _wellness.takenMeds,
                                onTap: _wellness.toggleMeds,
                                activeColor: AppColors.neonCyan,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: HabitChip(
                                label: 'Water',
                                icon: FontAwesomeIcons.droplet,
                                isActive: _wellness.drankWater,
                                onTap: _wellness.toggleWater,
                                activeColor: AppColors.neonBlue,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: HabitChip(
                                label: 'Sleep',
                                icon: FontAwesomeIcons.moon,
                                isActive: _wellness.sleptWell,
                                onTap: _wellness.toggleSleep,
                                activeColor: AppColors.neonPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

          const SizedBox(height: 36),

          // SOS Section
          Center(
            child: Column(
              children: [
                Text(
                  'EMERGENCY',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white30,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 8),
                PulseButton(
                  onPressed: () => _showEmergencyDialog(),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 500.ms).scale(
              begin: const Offset(0.9, 0.9)),

          const SizedBox(height: 36),

          // Quick actions
          Text(
            'Quick Actions',
            style: AppTypography.titleWhite,
          ).animate().fadeIn(delay: 600.ms),

          const SizedBox(height: 16),

          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.5,
            children: [
              _ActionCard(
                icon: FontAwesomeIcons.stethoscope,
                label: 'AI Triage',
                subtitle: 'Symptom Analysis',
                color: AppColors.primaryStart,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TriageScreen()),
                ),
              ),
              _ActionCard(
                icon: FontAwesomeIcons.locationDot,
                label: 'Hospitals',
                subtitle: 'Find Nearby',
                color: AppColors.neonCyan,
                onTap: () => setState(() => _navIndex = 1),
              ),
              _ActionCard(
                icon: FontAwesomeIcons.idCard,
                label: 'Health ID',
                subtitle: 'View Passport',
                color: AppColors.info,
                onTap: () => setState(() => _navIndex = 2),
              ),
              _ActionCard(
                icon: FontAwesomeIcons.chartLine,
                label: 'History',
                subtitle: 'Past Results',
                color: AppColors.stable,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const QueueScreen()),
                ),
              ),
            ],
          ).animate().fadeIn(delay: 700.ms),

          const SizedBox(height: 28),

          // Recent activity
          Text(
            'Recent Activity',
            style: AppTypography.titleWhite,
          ).animate().fadeIn(delay: 800.ms),

          const SizedBox(height: 12),

          ..._buildActivityItems(),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  List<Widget> _buildActivityItems() {
    final activities = [
      ('AI Triage Completed', 'Risk Score: 32% — Stable', Icons.check_circle,
          AppColors.stable, '2h ago'),
      ('Vitals Recorded', 'HR: 72 bpm, SpO2: 98%', Icons.monitor_heart,
          AppColors.neonCyan, '5h ago'),
      ('Appointment Set', 'Dr. Smith — Cardiology', Icons.calendar_today,
          AppColors.info, '1d ago'),
    ];

    return activities.asMap().entries.map((entry) {
      final i = entry.key;
      final a = entry.value;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GlassCard.subtle(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: a.$4.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(a.$3, color: a.$4, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      a.$1,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      a.$2,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                a.$5,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: Colors.white30,
                ),
              ),
            ],
          ),
        ),
      ).animate().fadeIn(delay: (900 + i * 100).ms).slideX(begin: 0.05);
    }).toList();
  }

  void _showEmergencyDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.critical.withValues(alpha: 0.3)),
        ),
        title: Row(
          children: [
            Icon(Icons.emergency, color: AppColors.critical, size: 24),
            const SizedBox(width: 10),
            Text(
              'Emergency SOS',
              style: GoogleFonts.poppins(
                color: AppColors.critical,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        content: Text(
          'This will start an emergency triage and locate the nearest hospital. Continue?',
          style: GoogleFonts.inter(color: Colors.white70, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: GoogleFonts.inter(color: Colors.white30)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TriageScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.critical,
            ),
            child: Text('Start Triage',
                style: GoogleFonts.poppins(
                    color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
  Widget _buildMeshOrbs(Size size) {
    return Stack(
      children: [
        Positioned(
          top: -80,
          right: -60,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primaryStart.withValues(alpha: 0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -100,
          left: -80,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.neonCyan.withValues(alpha: 0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback? onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: AppSpacing.borderRadiusMd,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                padding: const EdgeInsets.all(8), // Reduced padding
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.12),
                      color.withValues(alpha: 0.04),
                    ],
                  ),
                  borderRadius: AppSpacing.borderRadiusMd,
                  border: Border.all(
                    color: color.withValues(alpha: 0.2),
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.center,
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: FaIcon(icon, color: color, size: 18),
                        ),
                        // Removed SizedBox(height: 8) to allow tighter packing if needed, 
                        // or keep it if space allows. fittedBox will handle it.
                        // Keeping a small gap is good for aesthetics, but let's make it minimal or removable.
                        // Removed SizedBox for strict scaling compliance
                        // const SizedBox(height: 4), 
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              label,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              subtitle,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.white38,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
