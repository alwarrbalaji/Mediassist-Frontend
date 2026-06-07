class SymptomResponse {
  final String possibleConditions;
  final String nextSteps;
  final String visitDoctorAdvice;
  final String urgencyLevel; // LOW, MEDIUM, HIGH
  final List<String> sources;
  final String disclaimer;

  SymptomResponse({
    required this.possibleConditions,
    required this.nextSteps,
    required this.visitDoctorAdvice,
    required this.urgencyLevel,
    required this.sources,
    required this.disclaimer,
  });

  factory SymptomResponse.fromJson(Map<String, dynamic> json) {
    return SymptomResponse(
      possibleConditions: json['possibleConditions'] ?? '',
      nextSteps: json['nextSteps'] ?? '',
      visitDoctorAdvice: json['visitDoctorAdvice'] ?? '',
      urgencyLevel: json['urgencyLevel'] ?? 'LOW',
      sources: List<String>.from(json['sources'] ?? []),
      disclaimer: json['disclaimer'] ?? '',
    );
  }
}
