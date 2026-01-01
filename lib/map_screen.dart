import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'Hospitals.dart';

class MapScreen extends StatefulWidget {
  final Function(Hospital)? onHospitalTap;

  const MapScreen({Key? key, this.onHospitalTap}) : super(key: key);

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late final MapController _mapController;
  // Initialize to Davanagere, Karnataka
  LatLng _center = LatLng(14.4666, 75.9242);

  // Current location marker (separate from hospital markers)
  Marker? _currentLocationMarker;

  // State variable for UI feedback
  bool _isLoadingLocation = false;

  // Popup state

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospitals Nearby'),
        backgroundColor: const Color(
          0xFF2F8D46,
        ), // GeeksforGeeks primary green color
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(initialCenter: _center, initialZoom: 14.0),
        children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName:
                'com.example.namer_app', // Required for OpenStreetMap usage
          ),

          // Add the MarkerLayer via StreamBuilder
          StreamBuilder<List<Hospital>>(
            stream: getHospitalsStream(),
            builder: (context, snapshot) {
              List<Marker> markers = [];

              // Add hospital markers if data exists
              if (snapshot.hasData) {
                final hospitals = snapshot.data!;
                markers.addAll(
                  hospitals.asMap().entries.map((entry) {
                    final hospital = entry.value;
                    return Marker(
                      width: 80.0,
                      height: 80.0,
                      point: LatLng(hospital.latitude, hospital.longitude),
                      child: GestureDetector(
                        onTap: () {
                          if (widget.onHospitalTap != null) {
                            widget.onHospitalTap!(hospital);
                          }
                        },
                        child: const Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 40.0,
                        ),
                      ),
                    );
                  }),
                );
              }

              // Add user location marker if available
              if (_currentLocationMarker != null) {
                markers.add(_currentLocationMarker!);
              }

              return MarkerLayer(markers: markers);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isLoadingLocation ? null : _getCurrentLocation,
        tooltip: 'Get Location',
        backgroundColor: const Color(
          0xFF2F8D46,
        ), // GeeksforGeeks primary green color
        child: _isLoadingLocation
            ? const Padding(
                padding: EdgeInsets.all(12.0),
                child: CircularProgressIndicator(color: Colors.white),
              )
            : const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }

  Future<void> _getCurrentLocation() async {
    // Start loading indicator
    setState(() {
      _isLoadingLocation = true;
    });

    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Location services are disabled. Please enable them in device settings.',
              ),
            ),
          );
        }
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Location permissions were denied.'),
              ),
            );
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Location permissions are permanently denied. Please enable them in your app settings.',
              ),
            ),
          );
        }
        return;
      }

      // When permissions are granted, get the position of the device.
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      LatLng newCenter = LatLng(position.latitude, position.longitude);

      // Update the state with the new center and the new marker
      setState(() {
        _center = newCenter;

        // Add current location marker
        _currentLocationMarker = Marker(
          width: 80.0,
          height: 80.0,
          point: newCenter,
          child: const Icon(Icons.location_on, color: Colors.blue, size: 40.0),
        );

        // Animate the map to the new location
        _mapController.move(_center, 14.3); // Zoom in a bit more to 15.0
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred while fetching location: $e'),
          ),
        );
      }
    } finally {
      // Stop loading indicator
      setState(() {
        _isLoadingLocation = false;
      });
    }
  }
}
