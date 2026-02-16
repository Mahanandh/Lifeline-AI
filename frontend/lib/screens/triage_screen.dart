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

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('AI Triage', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 24)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryStart,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppTheme.primaryStart,
          indicatorSize: TabBarIndicatorSize.label,
          labelStyle: GoogleFonts.inter(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Voice Input', icon: Icon(FontAwesomeIcons.microphoneLines)),
            Tab(text: 'Manual Input', icon: Icon(FontAwesomeIcons.fileMedical)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          const _VoiceInputTab(),
          const _ManualInputTab(),
        ],
      ),
    );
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
        if (_isRecording)
          SizedBox(
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(10, (index) {
                return AnimatedBuilder(
                  animation: _waveController,
                  builder: (context, child) {
                    final randomHeight = 20 + Random().nextInt(60).toDouble();
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 100 + Random().nextInt(200)),
                      width: 10,
                      height: _isRecording ? randomHeight : 10,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryStart.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    );
                  },
                );
              }),
            ),
          )
        else
          const SizedBox(height: 100),

        const SizedBox(height: 50),

        GestureDetector(
          onLongPressStart: (_) => setState(() => _isRecording = true),
          onLongPressEnd: (_) {
            setState(() => _isRecording = false);
            // Simulate processing then navigate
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
              gradient: _isRecording ? AppTheme.primaryGradient : null,
              color: _isRecording ? null : Colors.grey[200],
              boxShadow: _isRecording ? [
                BoxShadow(color: AppTheme.primaryStart.withOpacity(0.5), blurRadius: 40, spreadRadius: 10)
              ] : [],
            ),
            child: Icon(
              FontAwesomeIcons.microphone,
              size: 60,
              color: _isRecording ? Colors.white : Colors.grey,
            ),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          _isRecording ? "Listening..." : "Hold to Record",
          style: Theme.of(context).textTheme.headlineMedium,
        ).animate().fadeIn(),
      ],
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
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Select Symptoms", style: Theme.of(context).textTheme.headlineMedium).animate().slideX(),
          const SizedBox(height: 20),
          ...["Chest Pain", "Difficulty Breathing", "Dizziness", "Fever", "Nausea"].map((symptom) {
            final isSelected = _selectedSymptoms.contains(symptom);
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryStart.withOpacity(0.1) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? AppTheme.primaryStart : Colors.grey[200]!,
                  width: isSelected ? 2 : 1
                ),
                boxShadow: isSelected ? [
                  BoxShadow(color: AppTheme.primaryStart.withOpacity(0.1), blurRadius: 10)
                ] : [],
              ),
              child: ListTile(
                onTap: () => _toggleSymptom(symptom),
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? AppTheme.primaryStart : Colors.grey,
                ),
                title: Text(
                  symptom, 
                  style: GoogleFonts.inter(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? AppTheme.primaryStart : Colors.black87
                  )
                ),
              ),
            ).animate().slideX(begin: 0.1, delay: Duration(milliseconds: 50 * ["Chest Pain", "Difficulty Breathing", "Dizziness", "Fever", "Nausea"].indexOf(symptom)));
          }),
          
          const SizedBox(height: 40),
          
          ElevatedButton(
            onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => const QueueScreen()));
            },
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Analyze Symptoms"),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded)
              ],
            ),
          ).animate().fadeIn(delay: 500.ms).scale(),
        ],
      ),
    );
  }
}
