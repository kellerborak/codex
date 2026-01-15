class BreathingExercise {
  final String id;
  final String name;
  final String description;
  final int inhaleSeconds;
  final int holdSeconds;
  final int exhaleSeconds;
  final int cycles;
  final String? audioFile;

  BreathingExercise({
    required this.id,
    required this.name,
    required this.description,
    required this.inhaleSeconds,
    required this.holdSeconds,
    required this.exhaleSeconds,
    this.cycles = 5,
    this.audioFile,
  });

  int get totalDuration =>
      (inhaleSeconds + holdSeconds + exhaleSeconds) * cycles;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'inhaleSeconds': inhaleSeconds,
      'holdSeconds': holdSeconds,
      'exhaleSeconds': exhaleSeconds,
      'cycles': cycles,
      'audioFile': audioFile,
    };
  }

  factory BreathingExercise.fromJson(Map<String, dynamic> json) {
    return BreathingExercise(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      inhaleSeconds: json['inhaleSeconds'],
      holdSeconds: json['holdSeconds'],
      exhaleSeconds: json['exhaleSeconds'],
      cycles: json['cycles'] ?? 5,
      audioFile: json['audioFile'],
    );
  }

  // Pre-built exercises
  static List<BreathingExercise> getDefaultExercises() {
    return [
      BreathingExercise(
        id: '1',
        name: '4-7-8 Breathing',
        description:
            'A calming technique to reduce anxiety. Inhale for 4, hold for 7, exhale for 8.',
        inhaleSeconds: 4,
        holdSeconds: 7,
        exhaleSeconds: 8,
        cycles: 4,
      ),
      BreathingExercise(
        id: '2',
        name: 'Box Breathing',
        description:
            'Equal breathing technique used by Navy SEALs. Inhale, hold, exhale, hold - all for 4 seconds.',
        inhaleSeconds: 4,
        holdSeconds: 4,
        exhaleSeconds: 4,
        cycles: 5,
      ),
      BreathingExercise(
        id: '3',
        name: 'Quick Calm',
        description: 'Quick 2-minute exercise for immediate anxiety relief.',
        inhaleSeconds: 3,
        holdSeconds: 2,
        exhaleSeconds: 4,
        cycles: 6,
      ),
      BreathingExercise(
        id: '4',
        name: 'Deep Relaxation',
        description: 'Longer, deeper breathing for maximum relaxation.',
        inhaleSeconds: 5,
        holdSeconds: 5,
        exhaleSeconds: 7,
        cycles: 5,
      ),
    ];
  }
}
