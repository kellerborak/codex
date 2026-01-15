import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../models/breathing_exercise.dart';
import '../providers/progress_provider.dart';
import '../providers/user_data_provider.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen> {
  final List<BreathingExercise> _exercises =
      BreathingExercise.getDefaultExercises();
  BreathingExercise? _selectedExercise;
  bool _isExercising = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Breathing Exercises'),
      ),
      body: _selectedExercise == null
          ? _buildExerciseList()
          : _isExercising
              ? _buildExerciseInProgress()
              : _buildExerciseDetail(),
    );
  }

  Widget _buildExerciseList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Choose an Exercise',
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Breathing exercises can help reduce anxiety and calm your mind before making a call.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 24),
        ..._exercises.map((exercise) => _buildExerciseCard(exercise)),
      ],
    );
  }

  Widget _buildExerciseCard(BreathingExercise exercise) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedExercise = exercise;
          });
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.wind,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exercise.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${exercise.totalDuration ~/ 60} min ${exercise.totalDuration % 60} sec',
                          style:
                              Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                exercise.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExerciseDetail() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color:
                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: FaIcon(
              FontAwesomeIcons.wind,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            _selectedExercise!.name,
            style: Theme.of(context).textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            _selectedExercise!.description,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          _buildBreathingPattern(),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _isExercising = true;
                });
              },
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Start Exercise'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              setState(() {
                _selectedExercise = null;
              });
            },
            child: const Text('Choose Different Exercise'),
          ),
        ],
      ),
    );
  }

  Widget _buildBreathingPattern() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildPatternRow(
            'Inhale',
            _selectedExercise!.inhaleSeconds,
            FontAwesomeIcons.arrowDown,
          ),
          const SizedBox(height: 12),
          _buildPatternRow(
            'Hold',
            _selectedExercise!.holdSeconds,
            FontAwesomeIcons.pause,
          ),
          const SizedBox(height: 12),
          _buildPatternRow(
            'Exhale',
            _selectedExercise!.exhaleSeconds,
            FontAwesomeIcons.arrowUp,
          ),
          const Divider(height: 32),
          Text(
            'Repeat ${_selectedExercise!.cycles} times',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatternRow(String label, int seconds, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            FaIcon(
              icon,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
        Text(
          '$seconds sec',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ],
    );
  }

  Widget _buildExerciseInProgress() {
    return BreathingExercisePlayer(
      exercise: _selectedExercise!,
      onComplete: () async {
        // Update progress
        final progressProvider =
            Provider.of<ProgressProvider>(context, listen: false);
        await progressProvider.incrementBreathingExercises();

        final userDataProvider =
            Provider.of<UserDataProvider>(context, listen: false);
        await userDataProvider.updateStreak();

        if (mounted) {
          setState(() {
            _isExercising = false;
            _selectedExercise = null;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Great job! Exercise completed.'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      onCancel: () {
        setState(() {
          _isExercising = false;
        });
      },
    );
  }
}

class BreathingExercisePlayer extends StatefulWidget {
  final BreathingExercise exercise;
  final VoidCallback onComplete;
  final VoidCallback onCancel;

  const BreathingExercisePlayer({
    super.key,
    required this.exercise,
    required this.onComplete,
    required this.onCancel,
  });

  @override
  State<BreathingExercisePlayer> createState() =>
      _BreathingExercisePlayerState();
}

class _BreathingExercisePlayerState extends State<BreathingExercisePlayer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _timer;
  int _currentCycle = 0;
  String _currentPhase = 'inhale';
  int _secondsRemaining = 0;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _startExercise();
  }

  void _startExercise() {
    _currentCycle = 0;
    _currentPhase = 'inhale';
    _secondsRemaining = widget.exercise.inhaleSeconds;
    _startPhase();
  }

  void _startPhase() {
    int phaseDuration;
    switch (_currentPhase) {
      case 'inhale':
        phaseDuration = widget.exercise.inhaleSeconds;
        _controller.repeat();
        break;
      case 'hold':
        phaseDuration = widget.exercise.holdSeconds;
        _controller.stop();
        break;
      case 'exhale':
        phaseDuration = widget.exercise.exhaleSeconds;
        _controller.repeat(reverse: true);
        break;
      default:
        phaseDuration = 0;
    }

    _secondsRemaining = phaseDuration;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused) {
        setState(() {
          _secondsRemaining--;
          if (_secondsRemaining <= 0) {
            _nextPhase();
          }
        });
      }
    });
  }

  void _nextPhase() {
    if (_currentPhase == 'inhale') {
      _currentPhase = 'hold';
    } else if (_currentPhase == 'hold') {
      _currentPhase = 'exhale';
    } else {
      _currentCycle++;
      if (_currentCycle >= widget.exercise.cycles) {
        _complete();
        return;
      }
      _currentPhase = 'inhale';
    }
    _startPhase();
  }

  void _complete() {
    _timer?.cancel();
    _controller.stop();
    widget.onComplete();
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      if (_isPaused) {
        _controller.stop();
      } else {
        if (_currentPhase == 'inhale') {
          _controller.repeat();
        } else if (_currentPhase == 'exhale') {
          _controller.repeat(reverse: true);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Cycle ${_currentCycle + 1} of ${widget.exercise.cycles}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 48),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                width: 200 + (_controller.value * 50),
                height: 200 + (_controller.value * 50),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withOpacity(0.1 + (_controller.value * 0.2)),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 3,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentPhase.toUpperCase(),
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$_secondsRemaining',
                        style:
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _togglePause,
                icon: FaIcon(
                  _isPaused ? FontAwesomeIcons.play : FontAwesomeIcons.pause,
                  size: 16,
                ),
                label: Text(_isPaused ? 'Resume' : 'Pause'),
              ),
              const SizedBox(width: 16),
              TextButton.icon(
                onPressed: widget.onCancel,
                icon: const FaIcon(FontAwesomeIcons.xmark, size: 16),
                label: const Text('Stop'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
