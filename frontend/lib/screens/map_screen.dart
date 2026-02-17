import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
       vsync: this,
       duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            shape: BoxShape.circle
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Stack(
        children: [
          // Flutter Map OpenStreetMap
          FlutterMap(
            options: MapOptions(
               initialCenter: const LatLng(51.5, -0.09), // Default Center
               initialZoom: 13.0,
            ),
            children: [
               TileLayer(
                 urlTemplate: 'https://cartodb-basemaps-{s}.global.ssl.fastly.net/dark_all/{z}/{x}/{y}.png',
                 subdomains: const ['a', 'b', 'c'],
               ),
               MarkerLayer(
                 markers: [
                   // User Location (Pulse Marker)
                   Marker(
                     point: const LatLng(51.5, -0.09), 
                     width: 80,
                     height: 80,
                     child: _buildPulseMarker(),
                   ),
                   // Hospital 1
                   Marker(
                     point: const LatLng(51.51, -0.1),
                     width: 40,
                     height: 40,
                     child: _buildHospitalMarker(),
                   ),
                   // Hospital 2
                   Marker(
                     point: const LatLng(51.49, -0.08),
                     width: 40,
                     height: 40,
                     child: _buildHospitalMarker(),
                   ),
                   // Hospital 3
                   Marker(
                     point: const LatLng(51.51, -0.06),
                     width: 40,
                     height: 40,
                     child: _buildHospitalMarker(),
                   ),
                 ],
               ),
            ],
          ),

          // Glassmorphic Overlay
          Positioned(
             bottom: 30,
             left: 20,
             right: 20,
             child: ClipRRect(
               borderRadius: BorderRadius.circular(24),
               child: BackdropFilter(
                 filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                 child: Container(
                   padding: const EdgeInsets.all(20),
                   decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                      boxShadow: [
                         BoxShadow(
                           color: Colors.black.withOpacity(0.3),
                           blurRadius: 20,
                           offset: const Offset(0, 10),
                         )
                      ]
                   ),
                   child: Row(
                      children: [
                         Container(
                           padding: const EdgeInsets.all(12),
                           decoration: BoxDecoration(
                             color: Colors.redAccent.withOpacity(0.2),
                             shape: BoxShape.circle,
                             border: Border.all(color: Colors.redAccent)
                           ),
                           child: const Icon(Icons.local_hospital, color: Colors.redAccent, size: 28),
                         ),
                         const SizedBox(width: 16),
                         Expanded(
                           child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Text(
                                   "Nearest Hospital",
                                   style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
                                 ),
                                 Text(
                                   "City General",
                                   style: GoogleFonts.poppins(
                                      color: Colors.white, 
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18
                                   ),
                                 ),
                                 const SizedBox(height: 4),
                                 Row(
                                    children: [
                                      const Icon(Icons.location_on, color: Colors.white54, size: 14),
                                      const SizedBox(width: 4),
                                      Text("1.2 km", style: GoogleFonts.firaCode(color: Colors.white70, fontSize: 12)),
                                      const SizedBox(width: 12),
                                      const Icon(Icons.access_time, color: Colors.white54, size: 14),
                                      const SizedBox(width: 4),
                                      Text("12 mins wait", style: GoogleFonts.firaCode(color: Colors.greenAccent, fontSize: 12)),
                                    ],
                                 )
                              ],
                           ),
                         ),
                         Container(
                           padding: const EdgeInsets.all(8),
                           decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              shape: BoxShape.circle,
                           ),
                           child: const Icon(Icons.navigation_outlined, color: Colors.white),
                         )
                      ],
                   ),
                 ),
               ),
             ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5, end: 0),
          ),
        ],
      ),
    );
  }

  Widget _buildPulseMarker() {
     return AnimatedBuilder(
       animation: _pulseController,
       builder: (context, child) {
          return Stack(
             alignment: Alignment.center,
             children: [
                // Ripple
                Transform.scale(
                  scale: 1.0 + (_pulseController.value * 1.5),
                  child: Container(
                     width: 40,
                     height: 40,
                     decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.redAccent.withOpacity((1 - _pulseController.value) * 0.5),
                     ),
                  ),
                ),
                // Core
                Container(
                   width: 20,
                   height: 20,
                   decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.redAccent,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                         BoxShadow(color: Colors.redAccent.withOpacity(0.5), blurRadius: 10)
                      ]
                   ),
                )
             ],
          );
       }
     );
  }

  Widget _buildHospitalMarker() {
     return const Icon(Icons.location_on, color: Colors.white, size: 40)
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scale(begin: const Offset(1,1), end: const Offset(1.1, 1.1), duration: 2000.ms);
  }
}
