class CalculationResult {
  final String kodeSolusi;
  final double score;

  CalculationResult({
    required this.kodeSolusi,
    required this.score,
  });

  factory CalculationResult.fromJson(Map<String, dynamic> json) =>
      CalculationResult(
        kodeSolusi: json["kode_solusi"],
        score: json["score"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "kode_solusi": kodeSolusi,
        "score": score,
      };
}
