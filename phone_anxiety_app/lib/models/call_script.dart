class CallScript {
  final String id;
  final String title;
  final String category; // e.g., "ordering food", "medical", "customer service"
  final List<String> scriptLines;
  final bool isCustom; // User-created vs pre-built
  final DateTime createdAt;
  final int timesUsed;
  final String? description;

  CallScript({
    required this.id,
    required this.title,
    required this.category,
    required this.scriptLines,
    this.isCustom = false,
    required this.createdAt,
    this.timesUsed = 0,
    this.description,
  });

  CallScript copyWith({
    String? id,
    String? title,
    String? category,
    List<String>? scriptLines,
    bool? isCustom,
    DateTime? createdAt,
    int? timesUsed,
    String? description,
  }) {
    return CallScript(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      scriptLines: scriptLines ?? this.scriptLines,
      isCustom: isCustom ?? this.isCustom,
      createdAt: createdAt ?? this.createdAt,
      timesUsed: timesUsed ?? this.timesUsed,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'scriptLines': scriptLines,
      'isCustom': isCustom,
      'createdAt': createdAt.toIso8601String(),
      'timesUsed': timesUsed,
      'description': description,
    };
  }

  factory CallScript.fromJson(Map<String, dynamic> json) {
    return CallScript(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      scriptLines: List<String>.from(json['scriptLines']),
      isCustom: json['isCustom'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      timesUsed: json['timesUsed'] ?? 0,
      description: json['description'],
    );
  }
}
