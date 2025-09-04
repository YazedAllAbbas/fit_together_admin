class IllnessFood {
  final String illness;
  final List<String> foodsToAvoid;
  final List<String> sources;

  IllnessFood({
    required this.illness,
    required this.foodsToAvoid,
    required this.sources,
  });

  Map<String, dynamic> toJson() => {
        "illness": illness,
        "foods_to_avoid": foodsToAvoid,
        "sources": sources,
      };

  /// لإرسال كـ List
  static List<Map<String, dynamic>> toJsonList(List<IllnessFood> illnesses) {
    return illnesses.map((i) => i.toJson()).toList();
  }
}
