import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

import '../providers/progress_provider.dart';
import '../providers/user_data_provider.dart';
import '../models/anxiety_log.dart';
import '../widgets/log_anxiety_dialog.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Progress'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Logs'),
            Tab(text: 'Achievements'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          OverviewTab(),
          LogsTab(),
          AchievementsTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const LogAnxietyDialog(),
          );
        },
        icon: const FaIcon(FontAwesomeIcons.plus, size: 20),
        label: const Text('Log Anxiety'),
      ),
    );
  }
}

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<ProgressProvider>(context);
    final userDataProvider = Provider.of<UserDataProvider>(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Streak Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatColumn(
                      context,
                      'Current Streak',
                      '${userDataProvider.currentStreak}',
                      FontAwesomeIcons.fire,
                      Theme.of(context).colorScheme.primary,
                    ),
                    _buildStatColumn(
                      context,
                      'Longest Streak',
                      '${userDataProvider.longestStreak}',
                      FontAwesomeIcons.trophy,
                      Colors.amber,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Stats Cards
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                'Practice Calls',
                '${progressProvider.practiceSessions.length}',
                FontAwesomeIcons.phone,
                Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                context,
                'Breathing',
                '${progressProvider.totalBreathingExercises}',
                FontAwesomeIcons.wind,
                Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                'Anxiety Logs',
                '${progressProvider.anxietyLogs.length}',
                FontAwesomeIcons.chartLine,
                Theme.of(context).colorScheme.tertiary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                context,
                'Avg. Anxiety',
                progressProvider.anxietyLogs.isEmpty
                    ? '-'
                    : progressProvider.getAverageAnxietyLevel().toStringAsFixed(1),
                FontAwesomeIcons.heartPulse,
                Colors.red.shade300,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Recent Activity
        Text(
          'Recent Activity',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),

        if (progressProvider.practiceSessions.isEmpty &&
            progressProvider.anxietyLogs.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Column(
                  children: [
                    FaIcon(
                      FontAwesomeIcons.chartLine,
                      size: 48,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No activity yet',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Start practicing to see your progress here',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          ..._buildRecentActivity(context, progressProvider),
      ],
    );
  }

  List<Widget> _buildRecentActivity(
    BuildContext context,
    ProgressProvider provider,
  ) {
    final allActivity = [
      ...provider.practiceSessions.map((s) => MapEntry('practice', s)),
      ...provider.anxietyLogs.map((l) => MapEntry('log', l)),
    ];

    allActivity.sort((a, b) {
      final aTime = a.key == 'practice'
          ? (a.value as dynamic).timestamp
          : (a.value as dynamic).timestamp;
      final bTime = b.key == 'practice'
          ? (b.value as dynamic).timestamp
          : (b.value as dynamic).timestamp;
      return bTime.compareTo(aTime);
    });

    return allActivity.take(5).map((entry) {
      if (entry.key == 'practice') {
        final session = entry.value as dynamic;
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor:
                  Theme.of(context).colorScheme.secondary.withOpacity(0.1),
              child: FaIcon(
                FontAwesomeIcons.phone,
                color: Theme.of(context).colorScheme.secondary,
                size: 20,
              ),
            ),
            title: Text('Practice: ${session.scenario}'),
            subtitle: Text(
              DateFormat('MMM d, y • h:mm a').format(session.timestamp),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                5,
                (i) => FaIcon(
                  i < session.confidenceRating
                      ? FontAwesomeIcons.solidStar
                      : FontAwesomeIcons.star,
                  size: 12,
                  color: Colors.amber,
                ),
              ),
            ),
          ),
        );
      } else {
        final log = entry.value as AnxietyLog;
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor:
                  Theme.of(context).colorScheme.tertiary.withOpacity(0.1),
              child: FaIcon(
                FontAwesomeIcons.heartPulse,
                color: Theme.of(context).colorScheme.tertiary,
                size: 20,
              ),
            ),
            title: Text('Anxiety Log: Level ${log.anxietyLevel}/10'),
            subtitle: Text(
              DateFormat('MMM d, y • h:mm a').format(log.timestamp),
            ),
            trailing: log.notes != null
                ? const FaIcon(FontAwesomeIcons.noteSticky, size: 16)
                : null,
          ),
        );
      }
    }).toList();
  }

  Widget _buildStatColumn(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        FaIcon(icon, size: 32, color: color),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FaIcon(icon, size: 24, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class LogsTab extends StatelessWidget {
  const LogsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<ProgressProvider>(context);
    final logs = progressProvider.anxietyLogs.reversed.toList();

    if (logs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.clipboardList,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No anxiety logs yet',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Track your anxiety levels over time',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateFormat('EEEE, MMM d, y').format(log.timestamp),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _getAnxietyColor(log.anxietyLevel)
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${log.anxietyLevel}/10',
                        style: TextStyle(
                          color: _getAnxietyColor(log.anxietyLevel),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  DateFormat('h:mm a').format(log.timestamp),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (log.notes != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    log.notes!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
                if (log.trigger != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const FaIcon(FontAwesomeIcons.tag, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        'Trigger: ${log.trigger}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getAnxietyColor(int level) {
    if (level <= 3) return Colors.green;
    if (level <= 6) return Colors.orange;
    return Colors.red;
  }
}

class AchievementsTab extends StatelessWidget {
  const AchievementsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<ProgressProvider>(context);
    final unlocked = progressProvider.unlockedAchievements;
    final locked = progressProvider.lockedAchievements;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (unlocked.isNotEmpty) ...[
          Text(
            'Unlocked (${unlocked.length})',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          ...unlocked.map((achievement) => _buildAchievementCard(
                context,
                achievement,
                true,
              )),
          const SizedBox(height: 24),
        ],
        Text(
          'Locked (${locked.length})',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        ...locked.map((achievement) => _buildAchievementCard(
              context,
              achievement,
              false,
            )),
      ],
    );
  }

  Widget _buildAchievementCard(
    BuildContext context,
    achievement,
    bool unlocked,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Opacity(
        opacity: unlocked ? 1.0 : 0.5,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: unlocked
                      ? Colors.amber.withOpacity(0.2)
                      : Colors.grey.shade300,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    achievement.icon,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      achievement.title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      achievement.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (!unlocked) ...[
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: achievement.progress,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation(
                          Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${achievement.currentValue}/${achievement.targetValue}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
