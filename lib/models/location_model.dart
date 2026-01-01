class LocationModel {
  String name;
  String description;
  double lat;
  double lng;
  bool isSelected;

  LocationModel({
    required this.name,
    required this.description,
    required this.lat,
    required this.lng,
    this.isSelected = false,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'lat': lat,
    'lng': lng,
    'isSelected': isSelected,
  };

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'],
      description: json['description'],
      lat: json['lat'],
      lng: json['lng'],
      isSelected: json['isSelected'] ?? false,
    );
  }
}
