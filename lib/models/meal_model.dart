class Meal {
  final int id;
  final String name;
  final String description;
  final List<int> ingredients; // IDs of foods
  final String price;
  final List<int> restaurant; // IDs of restaurants

  Meal({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.price,
    required this.restaurant,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      ingredients: List<int>.from(json['ingredients']),
      price: json['price'],
      restaurant: List<int>.from(json['restaurant']),
    );
  }
}
