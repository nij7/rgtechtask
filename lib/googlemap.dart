import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ScreenGooglemap extends StatefulWidget {
  const ScreenGooglemap({super.key});

  @override
  State<ScreenGooglemap> createState() => _ScreenGooglemapState();
}

class _ScreenGooglemapState extends State<ScreenGooglemap> {
  
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: GoogleMap(initialCameraPosition: CameraPosition(target: LatLng(9.590648163877615, 76.52299595911765), zoom: 12)),

    );
  }
}