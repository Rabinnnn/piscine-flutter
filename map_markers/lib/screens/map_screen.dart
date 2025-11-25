import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_place/google_place.dart';

import '../models/favorite_place.dart';
import '../services/storage.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller = Completer();

  static const CameraPosition _initialCamera = CameraPosition(
    target: LatLng(0, 0),
    zoom: 2,
  );

  final Map<MarkerId, Marker> _markers = {};

  late GooglePlace _googlePlace;
  List<FavoritePlace> _places = [];
  List<AutocompletePrediction> _predictions = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _googlePlace = GooglePlace("YOUR_GOOGLE_API_KEY"); // replace with real key
    _loadPlaces();
    _moveToUser();
  }

  // -------------------------------------------------------------
  // LOAD SAVED FAVORITE PLACES
  // -------------------------------------------------------------
  Future<void> _loadPlaces() async {
    final list = await Storage.load();
    setState(() {
      _places = list;
      _markers.clear();

      for (final p in _places) {
        final id = MarkerId(p.id);
        _markers[id] = Marker(
          markerId: id,
          position: LatLng(p.lat, p.lng),
          infoWindow: InfoWindow(
            title: p.title,
            snippet: p.address,
          ),
          onTap: () => _showInfo(p),
        );
      }
    });
  }

  // SHOW MARKER DIALOG
  void _showInfo(FavoritePlace p) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(p.title),
        content: Text(p.address ?? "No address recorded"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // MOVE MAP CAMERA TO USER POSITION
  // -------------------------------------------------------------
  Future<void> _moveToUser() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) return;

    final pos = await Geolocator.getCurrentPosition();

    final controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newLatLngZoom(
        LatLng(pos.latitude, pos.longitude),
        15,
      ),
    );
  }

  // -------------------------------------------------------------
  // SEARCH FOR PLACES
  // -------------------------------------------------------------
  void _searchPlaces(String input) async {
    if (input.isEmpty) {
      setState(() => _predictions = []);
      return;
    }

    final result = await _googlePlace.autocomplete.get(input);
    setState(() {
      _predictions = result?.predictions ?? [];
    });
  }

  Future<void> _goToPlace(String placeId) async {
    final details = await _googlePlace.details.get(placeId);

    if (details == null || details.result == null) return;

    final loc = details.result!.geometry!.location!;
    final latLng = LatLng(loc.lat!, loc.lng!);

    final controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newLatLngZoom(latLng, 16),
    );

    setState(() => _predictions = []);
  }

  // -------------------------------------------------------------
  // MAIN UI
  // -------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ------------------ MAP -------------------
        GoogleMap(
          initialCameraPosition: _initialCamera,
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          markers: Set<Marker>.of(_markers.values),
          onMapCreated: (controller) {
            _controller.complete(controller);
          },
        ),

        // ------------------ SEARCH BAR -------------------
        Positioned(
          top: 40,
          left: 15,
          right: 15,
          child: Column(
            children: [
              Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(10),
                child: TextField(
                  controller: _searchController,
                  onChanged: _searchPlaces,
                  decoration: InputDecoration(
                    hintText: "Search places...",
                    prefixIcon: const Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(15),
                  ),
                ),
              ),

              // Suggestions list
              if (_predictions.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 5),
                  padding: const EdgeInsets.all(8),
                  color: Colors.white,
                  child: Column(
                    children: _predictions
                        .map(
                          (p) => ListTile(
                            title: Text(p.description ?? ""),
                            onTap: () => _goToPlace(p.placeId!),
                          ),
                        )
                        .toList(),
                  ),
                ),
            ],
          ),
        ),

        // ------------------ CURRENT LOCATION BUTTON -------------------
        Positioned(
          bottom: 30,
          right: 15,
          child: FloatingActionButton(
            child: const Icon(Icons.my_location),
            onPressed: _moveToUser,
          ),
        ),
      ],
    );
  }
}
