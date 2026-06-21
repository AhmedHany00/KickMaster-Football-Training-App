import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Using Cairo as default location
  static final LatLng _initialPosition = LatLng(30.0444, 31.2357);
  final String _mapboxAccessToken = 'YOUR_MAPBOX_ACCESS_TOKEN_HERE';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Pitches'),
        backgroundColor: const Color(0xFF00A859),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: _initialPosition,
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate:
                'https://api.mapbox.com/styles/v1/mapbox/streets-v11/tiles/256/{z}/{x}/{y}@2x?access_token={accessToken}',
            additionalOptions: {
              'accessToken': _mapboxAccessToken,
            },
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(30.0444, 31.2357),
                width: 80,
                height: 80,
                child: const Column(
                  children: [
                     Icon(
                      Icons.location_on,
                      color: Color(0xFF00A859),
                      size: 40,
                    ),
                    Text(
                      'Main Pitch',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 12,
                        backgroundColor: Colors.white, 
                      ),
                    ),
                  ],
                ),
              ),
              Marker(
                point: LatLng(30.0480, 31.2420),
                width: 80,
                height: 80,
                child: const Column(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Color(0xFF00A859),
                      size: 40,
                    ),
                    Text('City Club', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, backgroundColor: Colors.white)),
                  ],
                ),
              ),
              Marker(
                point: LatLng(30.0380, 31.2290),
                width: 80,
                height: 80,
                child: const Column(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Color(0xFF00A859),
                      size: 40,
                    ),
                    Text('Youth Academy', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, backgroundColor: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
          // Attribution is required by Mapbox
          RichAttributionWidget(
            attributions: [
              TextSourceAttribution(
                'OpenStreetMap contributors',
                onTap: () {},
              ),
              TextSourceAttribution(
                'Mapbox',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
