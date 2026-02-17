import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import 'queue_screen.dart';

class TriageScreen extends StatefulWidget {
  const TriageScreen({super.key});

  @override
  State<TriageScreen> createState() => _TriageScreenState();
}

class _TriageScreenState extends State<TriageScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  final Color _darkBlue = const Color(0xFF102A43);
  final Color _slateGrey = const Color(0xFF627D98);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'AI Triage', 
          style: GoogleFonts.poppins(color: _darkBlue, fontWeight: FontWeight.bold, fontSize: 24)
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent, // Fully transparent for gradient
        foregroundColor: _darkBlue,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: _buildGlassTabBar(),
        ),
      ),
      body: Stack(
        children: [
          // Mesh Gradient Background (Consistent with Dashboard)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFF0F4F8), Color(0xFFD9E2EC)],
              ),
            ),
          ),
          
          // Organic Blob
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryStart.withOpacity(0.03),
              ),
            ),
          ),

          SafeArea(
            child: TabBarView(
              controller: _tabController,
              children: [
                const _VoiceInputTab(),
                const _ManualInputTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.4)),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: AppTheme.primaryStart,
        unselectedLabelColor: _slateGrey,
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(4),
        labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        tabs: const [
          Tab(text: 'Voice Input', icon: Icon(FontAwesomeIcons.microphoneLines, size: 20)),
          Tab(text: 'Manual Input', icon: Icon(FontAwesomeIcons.fileMedical, size: 20)),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.5, end: 0);
  }
}

class _VoiceInputTab extends StatefulWidget {
  const _VoiceInputTab();

  @override
  State<_VoiceInputTab> createState() => _VoiceInputTabState();
}

class _VoiceInputTabState extends State<_VoiceInputTab> with SingleTickerProviderStateMixin {
  bool _isRecording = false;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000)
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 120,
          child: _isRecording ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(10, (index) {
              return _buildWaveBar();
            }),
          ) : const SizedBox(),
        ),

        const SizedBox(height: 40),

        GestureDetector(
          onLongPressStart: (_) => setState(() => _isRecording = true),
          onLongPressEnd: (_) {
            setState(() => _isRecording = false);
            Future.delayed(const Duration(seconds: 1), () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => const QueueScreen()));
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: _isRecording ? 180 : 150,
            height: _isRecording ? 180 : 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.8), // Glassy base
              gradient: _isRecording ? AppTheme.primaryGradient : null,
              boxShadow: [
                BoxShadow(
                   color: _isRecording ? AppTheme.primaryStart.withOpacity(0.4) : Colors.black.withOpacity(0.05),
                   blurRadius: _isRecording ? 40 : 20,
                   spreadRadius: _isRecording ? 10 : 0,
                   offset: const Offset(0, 10)
                )
              ],
            ),
            child: Icon(
              FontAwesomeIcons.microphone,
              size: 60,
              color: _isRecording ? Colors.white : const Color(0xFF627D98),
            ),
          ),
        ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),

        const SizedBox(height: 40),

        Text(
          _isRecording ? "Listening..." : "Hold to Record",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF102A43),
          ),
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.5, end: 0),
        
        Text(
           "Describe your symptoms naturally",
           style: GoogleFonts.poppins(color: const Color(0xFF627D98)),
        ).animate().fadeIn(delay: 300.ms),
      ],
    );
  }

  Widget _buildWaveBar() {
    return AnimatedBuilder(
      animation: _waveController,
      builder: (context, child) {
        final randomHeight = 20 + Random().nextInt(80).toDouble();
        return AnimatedContainer(
          duration: Duration(milliseconds: 100 + Random().nextInt(200)),
          width: 8,
          height: randomHeight,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: AppTheme.primaryStart.withOpacity(0.7),
            borderRadius: BorderRadius.circular(50),
          ),
        );
      },
    );
  }
}

class _ManualInputTab extends StatefulWidget {
  const _ManualInputTab();

  @override
  State<_ManualInputTab> createState() => _ManualInputTabState();
}

class _ManualInputTabState extends State<_ManualInputTab> {
  final Set<String> _selectedSymptoms = {};

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final symptoms = ["Chest Pain", "Difficulty Breathing", "Dizziness", "Fever", "Nausea"];
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Select Symptoms", 
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF102A43))
          ).animate().slideX(),
          
          const SizedBox(height: 20),
          
          ...symptoms.asMap().entries.map((entry) {
            final index = entry.key;
            final symptom = entry.value;
            final isSelected = _selectedSymptoms.contains(symptom);
            
            return _buildGlassListTile(symptom, isSelected, () => _toggleSymptom(symptom))
                .animate()
                .slideX(begin: 0.1, delay: Duration(milliseconds: 50 * index))
                .fadeIn();
          }),
          
          const SizedBox(height: 40),
          
          ElevatedButton(
            onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => const QueueScreen()));
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              backgroundColor: AppTheme.primaryStart,
              elevation: 10,
              shadowColor: AppTheme.primaryStart.withOpacity(0.4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Analyze Symptoms", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_rounded, size: 20)
              ],
            ),
          ).animate().fadeIn(delay: 500.ms).scale(),
        ],
      ),
    );
  }

  Widget _buildGlassListTile(String title, bool isSelected, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryStart.withOpacity(0.1) : Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppTheme.primaryStart : Colors.white.withOpacity(0.4),
                width: isSelected ? 2 : 1.5
              ),
            ),
            child: ListTile(
              onTap: onTap,
              leading: Icon(
                isSelected ? Icons.check_circle : Icons.circle_outlined,
                color: isSelected ? AppTheme.primaryStart : const Color(0xFF627D98),
              ),
              title: Text(
                title, 
                style: GoogleFonts.poppins(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? AppTheme.primaryStart : const Color(0xFF102A43)
                )
              ),
            ),
          ),
        ),
      ),
    );
  }
}
