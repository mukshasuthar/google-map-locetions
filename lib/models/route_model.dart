import 'package:google_maps_flutter/google_maps_flutter.dart';

class RouteModel {
  final String startName;
  final String endName;
  final List<LatLng> points;

  RouteModel({
    required this.startName,
    required this.endName,
    required this.points,
  });

  Map<String, dynamic> toJson() => {
    'startName': startName,
    'endName': endName,
    'points': points
        .map((e) => {'lat': e.latitude, 'lng': e.longitude})
        .toList(),
  };

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      startName: json['startName'],
      endName: json['endName'],
      points: (json['points'] as List)
          .map((e) => LatLng(e['lat'], e['lng']))
          .toList(),
    );
  }
}




