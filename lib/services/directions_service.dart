import 'dart:convert';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DirectionsService {
  static const String _apiKey = "AIzaSyCGYDxk3-CPiABasO8In1EkbsfwlH2mSng";
  // static const String _apiKey = "AIzaSyByrnUCQsf4kpOYPRXniy7vs2G4F7lLZbo";

  

  static Future<List<LatLng>> getRoute(
    LatLng origin,
    LatLng destination,
  ) async {
    final url =
        'https://maps.googleapis.com/maps/api/directions/json'
        '?origin=${origin.latitude},${origin.longitude}'
        '&destination=${destination.latitude},${destination.longitude}'
        '&mode=driving'
        '&key=$_apiKey';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);
   
    print("Directions API");
    print(response.body);
    print(response.statusCode);
    print("Directions Response => ${response.body}");

    if (data['status'] != 'OK') {
      print("Directions Error => ${data['error_message']}");
      return [];
    }

    final points = data['routes'][0]['overview_polyline']['points'];
    final decoded = PolylinePoints().decodePolyline(points);

    return decoded.map((e) => LatLng(e.latitude, e.longitude)).toList();
  }
}