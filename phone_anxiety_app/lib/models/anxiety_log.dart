class AnxietyLog {
  final String id;
  final DateTime timestamp;
  final int anxietyLevel; // 1-10 scale
  final String? notes;
  final String? trigger; // What caused the anxiety
  final bool beforeCall;
  final String? callType; // e.g., "work", "personal", "medical"

  AnxietyLog({
    required this.id,
    required this.timestamp,
    required this.anxietyLevel,
    this.notes,
    this.trigger,
    this.beforeCall = false,
    this.callType,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'anxietyLevel': anxietyLevel,
      'notes': notes,
      'trigger': trigger,
      'beforeCall': beforeCall,
      'callType': callType,
    };
  }

  factory AnxietyLog.fromJson(Map<String, dynamic> json) {
    return AnxietyLog(
      id: json['id'],
      timestamp: DateTime.parse(json['timestamp']),
      anxietyLevel: json['anxietyLevel'],
      notes: json['notes'],
      trigger: json['trigger'],
      beforeCall: json['beforeCall'] ?? false,
      callType: json['callType'],
    );
  }
}
