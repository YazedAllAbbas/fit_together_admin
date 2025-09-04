class Food {
  final int id;
  final String name;
  final String calories;

  Food({
    required this.id,
    required this.name,
    required this.calories,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      name: json['name'],
      calories: json['calories'],
    );
  }
}
