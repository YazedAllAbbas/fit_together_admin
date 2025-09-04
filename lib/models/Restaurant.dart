class Restaurant {
  final int id;
  final String name;
  final String location;

  Restaurant({required this.id, required this.name, required this.location});

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      location: json['location'],
    );
  }
}
