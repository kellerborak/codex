class PracticeSession {
  final String id;
  final DateTime timestamp;
  final String scenario; // e.g., "Restaurant order", "Doctor appointment"
  final int duration; // in seconds
  final int confidenceRating; // 1-5 stars
  final bool completed;
  final String? notes;
  final int anxietyBefore; // 1-10
  final int anxietyAfter; // 1-10

  PracticeSession({
    required this.id,
    required this.timestamp,
    required this.scenario,
    required this.duration,
    required this.confidenceRating,
    this.completed = true,
    this.notes,
    required this.anxietyBefore,
    required this.anxietyAfter,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'scenario': scenario,
      'duration': duration,
      'confidenceRating': confidenceRating,
      'completed': completed,
      'notes': notes,
      'anxietyBefore': anxietyBefore,
      'anxietyAfter': anxietyAfter,
    };
  }

  factory PracticeSession.fromJson(Map<String, dynamic> json) {
    return PracticeSession(
      id: json['id'],
      timestamp: DateTime.parse(json['timestamp']),
      scenario: json['scenario'],
      duration: json['duration'],
      confidenceRating: json['confidenceRating'],
      completed: json['completed'] ?? true,
      notes: json['notes'],
      anxietyBefore: json['anxietyBefore'],
      anxietyAfter: json['anxietyAfter'],
    );
  }
}
