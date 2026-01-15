import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:uuid/uuid.dart';

import '../services/ai_conversation_service.dart';
import '../models/practice_session.dart';
import '../providers/progress_provider.dart';
import '../providers/user_data_provider.dart';

class PracticeCallScreen extends StatefulWidget {
  const PracticeCallScreen({super.key});

  @override
  State<PracticeCallScreen> createState() => _PracticeCallScreenState();
}

class _PracticeCallScreenState extends State<PracticeCallScreen> {
  final List<String> _scenarios = [
    'Restaurant Order',
    'Doctor Appointment',
    'Customer Service',
    'Salon Appointment',
  ];

  String? _selectedScenario;
  bool _isInCall = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice Call'),
      ),
      body: _isInCall
          ? CallSimulator(
              scenario: _selectedScenario!,
              onEnd: () {
                setState(() {
                  _isInCall = false;
                  _selectedScenario = null;
                });
              },
            )
          : _buildScenarioSelection(),
    );
  }

  Widget _buildScenarioSelection() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Choose a Scenario',
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Practice makes perfect! Select a scenario to simulate a phone call.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 24),
        ..._scenarios.map(
          (scenario) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: FaIcon(
                  FontAwesomeIcons.phone,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              title: Text(
                scenario,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              subtitle: Text(
                'Tap to start practicing',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              trailing: const FaIcon(
                FontAwesomeIcons.chevronRight,
                size: 16,
              ),
              onTap: () {
                setState(() {
                  _selectedScenario = scenario;
                  _isInCall = true;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}

class CallSimulator extends StatefulWidget {
  final String scenario;
  final VoidCallback onEnd;

  const CallSimulator({
    super.key,
    required this.scenario,
    required this.onEnd,
  });

  @override
  State<CallSimulator> createState() => _CallSimulatorState();
}

class _CallSimulatorState extends State<CallSimulator> {
  final AIConversationService _aiService = AIConversationService();
  final TextEditingController _messageController = TextEditingController();
  final List<ConversationTurn> _conversation = [];
  final ScrollController _scrollController = ScrollController();

  bool _isTyping = false;
  DateTime? _startTime;
  int _anxietyBefore = 5;
  int _anxietyAfter = 5;
  int _confidenceRating = 3;
  bool _showPreCallDialog = true;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showPreCallAssessment();
    });
  }

  void _showPreCallAssessment() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Before We Start'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('How anxious do you feel right now?'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(10, (index) {
                final level = index + 1;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _anxietyBefore = level;
                    });
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _anxietyBefore == level
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$level',
                        style: TextStyle(
                          color: _anxietyBefore == level
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            const Text(
              '1 = Calm, 10 = Very Anxious',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _startCall();
            },
            child: const Text('Start Call'),
          ),
        ],
      ),
    );
  }

  void _startCall() async {
    // AI starts the conversation
    final greeting = await _aiService.generateResponse(
      widget.scenario,
      '',
      [],
    );

    setState(() {
      _conversation.add(
        ConversationTurn(
          speaker: 'ai',
          text: greeting,
          timestamp: DateTime.now(),
        ),
      );
    });

    _scrollToBottom();
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final userMessage = _messageController.text.trim();
    _messageController.clear();

    setState(() {
      _conversation.add(
        ConversationTurn(
          speaker: 'user',
          text: userMessage,
          timestamp: DateTime.now(),
        ),
      );
      _isTyping = true;
    });

    _scrollToBottom();

    // Get AI response
    final response = await _aiService.generateResponse(
      widget.scenario,
      userMessage,
      _conversation,
    );

    setState(() {
      _conversation.add(
        ConversationTurn(
          speaker: 'ai',
          text: response,
          timestamp: DateTime.now(),
        ),
      );
      _isTyping = false;
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _endCall() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Call Complete!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('How do you feel now?'),
            const SizedBox(height: 16),
            const Text('Anxiety Level:'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(10, (index) {
                final level = index + 1;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _anxietyAfter = level;
                    });
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _anxietyAfter == level
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$level',
                        style: TextStyle(
                          color: _anxietyAfter == level
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            const Text('How confident did you feel?'),
            const SizedBox(height: 8),
            Row(
              children: List.generate(5, (index) {
                final rating = index + 1;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _confidenceRating = rating;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: FaIcon(
                      FontAwesomeIcons.solidStar,
                      color: rating <= _confidenceRating
                          ? Colors.amber
                          : Colors.grey.shade300,
                      size: 32,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final duration =
                  DateTime.now().difference(_startTime!).inSeconds;
              final session = PracticeSession(
                id: const Uuid().v4(),
                timestamp: _startTime!,
                scenario: widget.scenario,
                duration: duration,
                confidenceRating: _confidenceRating,
                anxietyBefore: _anxietyBefore,
                anxietyAfter: _anxietyAfter,
                completed: true,
              );

              final progressProvider =
                  Provider.of<ProgressProvider>(context, listen: false);
              await progressProvider.addPracticeSession(session);

              final userDataProvider =
                  Provider.of<UserDataProvider>(context, listen: false);
              await userDataProvider.updateStreak();

              if (mounted) {
                Navigator.pop(context);
                widget.onEnd();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _anxietyAfter < _anxietyBefore
                          ? 'Great job! Your anxiety decreased!'
                          : 'Good practice! Keep it up!',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Call Header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
          ),
          child: SafeArea(
            bottom: false,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: FaIcon(
                    FontAwesomeIcons.user,
                    color: Color(0xFF6B9BD1),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Practice Call',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        widget.scenario,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const FaIcon(
                    FontAwesomeIcons.phoneSlash,
                    color: Colors.white,
                  ),
                  onPressed: _endCall,
                ),
              ],
            ),
          ),
        ),

        // Conversation
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: _conversation.length + (_isTyping ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == _conversation.length && _isTyping) {
                return _buildTypingIndicator();
              }

              final turn = _conversation[index];
              final isUser = turn.speaker == 'user';

              return Align(
                alignment:
                    isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.7,
                  ),
                  decoration: BoxDecoration(
                    color: isUser
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    turn.text,
                    style: TextStyle(
                      color: isUser
                          ? Colors.white
                          : Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // Suggested Responses
        if (_conversation.isNotEmpty && !_isTyping)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _aiService
                    .getSuggestedResponses(
                      widget.scenario,
                      _conversation.where((t) => t.speaker == 'user').length,
                    )
                    .map(
                      (suggestion) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ActionChip(
                          label: Text(suggestion),
                          onPressed: () {
                            _messageController.text = suggestion;
                          },
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),

        // Input Field
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: const InputDecoration(
                      hintText: 'Type your message...',
                      border: InputBorder.none,
                    ),
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.paperPlane),
                  onPressed: _sendMessage,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 40,
              child: Text('...'),
            ),
          ],
        ),
      ),
    );
  }
}
