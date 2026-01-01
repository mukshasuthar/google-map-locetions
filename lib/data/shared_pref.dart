import 'dart:convert';
import 'package:map/models/location_model.dart';
import 'package:map/models/route_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static const locationKey = "locations";
  static const routeKey = "routes";

  static Future<void> saveLocations(List<LocationModel> list) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
      locationKey,
      list.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  static Future<List<LocationModel>> getLocations() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(locationKey);
    if (data == null) return [];
    return data.map((e) => LocationModel.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> saveRoutes(List<RouteModel> routes) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
      routeKey,
      routes.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  static Future<List<RouteModel>> getRoutes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(routeKey);
    if (data == null) return [];
    return data.map((e) => RouteModel.fromJson(jsonDecode(e))).toList();
  }
}