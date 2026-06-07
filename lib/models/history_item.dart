class HistoryItem {
  final String id;
  final String symptoms;
  final String possibleConditions;
  final String nextSteps;
  final String urgencyLevel;
  final List<String> sources;
  final String timestamp;

  HistoryItem({
    required this.id,
    required this.symptoms,
    required this.possibleConditions,
    required this.nextSteps,
    required this.urgencyLevel,
    required this.sources,
    required this.timestamp,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'] ?? '',
      symptoms: json['symptoms'] ?? '',
      possibleConditions: json['possibleConditions'] ?? '',
      nextSteps: json['nextSteps'] ?? '',
      urgencyLevel: json['urgencyLevel'] ?? 'LOW',
      sources: List<String>.from(json['sources'] ?? []),
      timestamp: json['timestamp'] ?? '',
    );
  }
}
