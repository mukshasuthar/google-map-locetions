import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map/screens/ui/dialogs/form_page_dialog.dart';
import 'package:map/data/shared_pref.dart';
import 'package:map/services/directions_service.dart';
import 'package:map/screens/ui/map/map.dart';
import 'package:map/models/location_model.dart';
import 'package:map/models/route_model.dart';
import 'package:map/screens/ui/poliline/poliline_page.dart';
import 'package:map/screens/ui/dialogs/list_delete_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<LocationModel> locations = [];
  List<RouteModel> routes = [];

  bool selectionMode = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    locations = await SharedPref.getLocations();
    routes = await SharedPref.getRoutes();
    setState(() {});
  }

  void toggleSelection(int index) {
    if (!locations[index].isSelected) {
      final selectedItems = locations.where((e) => e.isSelected).toList();
      if (selectedItems.length == 2) {
        selectedItems.first.isSelected = false;
      }
      locations[index].isSelected = true;
    } else {
      locations[index].isSelected = false;
    }

    if (!locations.any((e) => e.isSelected)) {
      selectionMode = false;
    }

    SharedPref.saveLocations(locations);
    setState(() {});
  }

  Future<void> createPolyline() async {
    final selected = locations.where((e) => e.isSelected).toList();
    if (selected.length != 2) return;

    final start = selected[0];
    final end = selected[1];

    final points = await DirectionsService.getRoute(
      LatLng(start.lat, start.lng),
      LatLng(end.lat, end.lng),
    );

    routes.add(
      RouteModel(startName: start.name, endName: end.name, points: points),
    );

    await SharedPref.saveRoutes(routes);

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MapPage(locations: selected, singleRouteOnly: true),
      ),
    );

    for (final l in locations) {
      l.isSelected = false;
    }

    await SharedPref.saveLocations(locations);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final selected = locations.where((e) => e.isSelected).toList();
  
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.greenAccent,
        actions: [
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PolylinePage()),
            ),
            child: const Text(
              "Polyline",
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    MapPage(locations: locations, singleRouteOnly: false),
              ),
            ),
            child: const Text("Map"),
          ),
        ],
      ),

      body: locations.isEmpty
          ? const Center(
              child: Text("No location added", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: locations.length,
              itemBuilder: (_, i) => ListTile(
                title: Text(locations[i].name),
                subtitle: Text(locations[i].description),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (locations[i].isSelected) const Icon(Icons.check_box),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.black),
                      onPressed: () async {
                        final shouldDelete = await showDialog<bool>(
                          context: context,
                          builder: (_) => const DeleteConfirmDialog(),
                        );

                        if (shouldDelete == true) {
                          locations.removeAt(i);
                          await SharedPref.saveLocations(locations);
                          setState(() {});
                        }
                      },
                    ),
                  ],
                ),
                onLongPress: () {
                  selectionMode = true;
                  toggleSelection(i);
                },
                onTap: () {
                  if (!selectionMode) return;
                  toggleSelection(i);
                },
              ),
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final res = await showDialog<LocationModel>(
            context: context,
            builder: (_) => AddLocationDialog(),
          );
          if (res != null) {
            locations.add(res);
            await SharedPref.saveLocations(locations);
            setState(() {});
          }
        },
        child: const Icon(Icons.add),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: selected.length == 2 ? createPolyline : null,
          child: const Text("Create Polyline"),
        ),
      ),
    );
  }
}
