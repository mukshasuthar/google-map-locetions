import 'package:flutter/material.dart';
import 'package:map/data/shared_pref.dart';
import 'package:map/models/route_model.dart';
import 'package:map/screens/ui/dialogs/list_delete_dialog.dart';

class PolylinePage extends StatefulWidget {
  const PolylinePage({super.key});

  @override
  State<PolylinePage> createState() => _PolylinePageState();
}

class _PolylinePageState extends State<PolylinePage> {
  List<RouteModel> routes = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    routes = await SharedPref.getRoutes();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Polylines"),
        backgroundColor: Colors.greenAccent,
      ),

      body: routes.isEmpty
          ? const Center(
              child: Text("No polylines added", style: TextStyle(fontSize: 18)),
            )
      :ListView.builder(
        itemCount: routes.length,
        itemBuilder: (_, i) {
          final r = routes[i];
          return ListTile(
            leading: const Icon(Icons.alt_route),
            title: Text("${r.startName} ${r.endName}"),
            subtitle: Text("Points: ${r.points.length}"),

            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.black),
              onPressed: () async {
                final shouldDelete = await showDialog<bool>(
                  context: context,
                  builder: (_) => const DeleteConfirmDialog(),
                );

                if (shouldDelete == true) {
                  routes.removeAt(i);
                  await SharedPref.saveRoutes(routes);
                  setState(() {});
                }
              },
            ),
          );
        },
      ),
    );
  }
}
