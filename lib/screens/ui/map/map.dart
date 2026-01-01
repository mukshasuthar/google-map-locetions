import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map/data/shared_pref.dart';
import 'package:map/services/directions_service.dart';
import 'package:map/models/location_model.dart';

class MapPage extends StatefulWidget {
  final List<LocationModel> locations;
  final bool singleRouteOnly;

  const MapPage({
    super.key,
    required this.locations,
    this.singleRouteOnly = false,
  });

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  @override
  void initState() {
    super.initState();
    _loadMap();
  }

  Future<void> _loadMap() async {
    markers.clear();
    polylines.clear();

    if (widget.singleRouteOnly && widget.locations.length == 2) {
      final start = widget.locations[0];
      final end = widget.locations[1];

      markers.addAll([
        Marker(
          markerId: const MarkerId("start"),
          position: LatLng(start.lat, start.lng),
        ),
        Marker(
          markerId: const MarkerId("end"),
          position: LatLng(end.lat, end.lng),
        ),
      ]);

      final points = await DirectionsService.getRoute(
        LatLng(start.lat, start.lng),
        LatLng(end.lat, end.lng),
      );

      polylines.add(
        Polyline(
          polylineId: const PolylineId("current_route"),
          color: Colors.blue,
          width: 6,
          points: points,
        ),
      );
    }

    if (!widget.singleRouteOnly) {
      for (final loc in widget.locations) {
        markers.add(
          Marker(
            markerId: MarkerId(loc.name),
            position: LatLng(loc.lat, loc.lng),
            infoWindow: InfoWindow(title: loc.name, snippet: loc.description),
          ),
        );
      }

      final routes = await SharedPref.getRoutes();
      for (int i = 0; i < routes.length; i++) {
        polylines.add(
          Polyline(
            polylineId: PolylineId("route_$i"),
            color: Colors.blue,
            width: 5,
            points: routes[i].points,
          ),
        );
      }
    }

    setState(() {});
  }

  LatLng getInitialLatLng() {
    if (widget.locations.isNotEmpty) {
      return LatLng(widget.locations.first.lat, widget.locations.first.lng);
    }
    return const LatLng(20.5937, 78.9629);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: getInitialLatLng(),
              zoom: widget.locations.isEmpty ? 0 : 10,
            ),
            markers: markers,
            polylines: polylines,
          ),

          Positioned(
            top: 20,
            left: 5,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
