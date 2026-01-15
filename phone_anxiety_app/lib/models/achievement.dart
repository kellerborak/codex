enum AchievementType {
  streak,
  practice,
  breathing,
  calls,
  progress,
}

class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon; // emoji or icon name
  final int targetValue;
  final int currentValue;
  final bool unlocked;
  final DateTime? unlockedAt;
  final String type; // maps to AchievementType

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.targetValue,
    this.currentValue = 0,
    this.unlocked = false,
    this.unlockedAt,
    required this.type,
  });

  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    String? icon,
    int? targetValue,
    int? currentValue,
    bool? unlocked,
    DateTime? unlockedAt,
    String? type,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      unlocked: unlocked ?? this.unlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      type: type ?? this.type,
    );
  }

  double get progress => currentValue / targetValue;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'targetValue': targetValue,
      'currentValue': currentValue,
      'unlocked': unlocked,
      'unlockedAt': unlockedAt?.toIso8601String(),
      'type': type,
    };
  }

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      icon: json['icon'],
      targetValue: json['targetValue'],
      currentValue: json['currentValue'] ?? 0,
      unlocked: json['unlocked'] ?? false,
      unlockedAt: json['unlockedAt'] != null
          ? DateTime.parse(json['unlockedAt'])
          : null,
      type: json['type'],
    );
  }
}
