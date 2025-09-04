class IllnessExercise {
  final String illness;
  final List<String> exercisesToAvoid;
  final List<String> saferAlternatives;
  final List<String> sources;

  IllnessExercise({
    required this.illness,
    required this.exercisesToAvoid,
    required this.saferAlternatives,
    required this.sources,
  });

  List<Map<String, dynamic>> toJsonList() {
    return [
      {
        "illness": illness,
        "exercises_to_avoid": exercisesToAvoid,
        "safer_alternatives": saferAlternatives,
        "sources": sources,
      }
    ];
  }
}
