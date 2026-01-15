import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/anxiety_log.dart';
import '../providers/progress_provider.dart';
import '../providers/user_data_provider.dart';

class LogAnxietyDialog extends StatefulWidget {
  const LogAnxietyDialog({super.key});

  @override
  State<LogAnxietyDialog> createState() => _LogAnxietyDialogState();
}

class _LogAnxietyDialogState extends State<LogAnxietyDialog> {
  int _anxietyLevel = 5;
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _triggerController = TextEditingController();
  bool _beforeCall = false;
  String? _callType;

  final List<String> _callTypes = [
    'Personal',
    'Work',
    'Medical',
    'Customer Service',
    'Other',
  ];

  @override
  void dispose() {
    _notesController.dispose();
    _triggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Log Anxiety Level'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('How anxious do you feel?'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(10, (index) {
                final level = index + 1;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _anxietyLevel = level;
                    });
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _anxietyLevel == level
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$level',
                        style: TextStyle(
                          color: _anxietyLevel == level
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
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
            const SizedBox(height: 24),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Before a call'),
              value: _beforeCall,
              onChanged: (value) {
                setState(() {
                  _beforeCall = value;
                });
              },
            ),
            if (_beforeCall) ...[
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Call Type',
                ),
                value: _callType,
                items: _callTypes.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _callType = value;
                  });
                },
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _triggerController,
              decoration: const InputDecoration(
                labelText: 'Trigger (optional)',
                hintText: 'What caused the anxiety?',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                hintText: 'Any additional thoughts...',
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () async {
            final log = AnxietyLog(
              id: const Uuid().v4(),
              timestamp: DateTime.now(),
              anxietyLevel: _anxietyLevel,
              notes: _notesController.text.isEmpty
                  ? null
                  : _notesController.text,
              trigger: _triggerController.text.isEmpty
                  ? null
                  : _triggerController.text,
              beforeCall: _beforeCall,
              callType: _callType,
            );

            final progressProvider =
                Provider.of<ProgressProvider>(context, listen: false);
            await progressProvider.addAnxietyLog(log);

            final userDataProvider =
                Provider.of<UserDataProvider>(context, listen: false);
            await userDataProvider.updateStreak();

            if (context.mounted) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Anxiety log saved'),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
