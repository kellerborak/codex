import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../providers/theme_provider.dart';
import '../providers/user_data_provider.dart';
import '../providers/accessibility_provider.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userDataProvider = Provider.of<UserDataProvider>(context);
    final accessibilityProvider = Provider.of<AccessibilityProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Profile Section
          _buildSectionHeader(context, 'Profile'),
          ListTile(
            leading: const CircleAvatar(
              child: FaIcon(FontAwesomeIcons.user),
            ),
            title: Text(
              userDataProvider.userName.isEmpty
                  ? 'Set your name'
                  : userDataProvider.userName,
            ),
            subtitle: const Text('Tap to change'),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
            onTap: () => _showNameDialog(context, userDataProvider),
          ),

          const Divider(),

          // Appearance Section
          _buildSectionHeader(context, 'Appearance'),
          SwitchListTile(
            secondary: FaIcon(
              themeProvider.isDarkMode
                  ? FontAwesomeIcons.moon
                  : FontAwesomeIcons.sun,
            ),
            title: const Text('Dark Mode'),
            subtitle: const Text('Use dark theme'),
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
          ),

          const Divider(),

          // Accessibility Section
          _buildSectionHeader(context, 'Accessibility'),
          SwitchListTile(
            secondary: const FaIcon(FontAwesomeIcons.microphone),
            title: const Text('Voice Commands'),
            subtitle: const Text('Enable voice control'),
            value: userDataProvider.enableVoiceCommands,
            onChanged: (value) {
              userDataProvider.setVoiceCommandsEnabled(value);
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.textHeight),
            title: const Text('Text Size'),
            subtitle: Text(
              _getTextSizeLabel(accessibilityProvider.textSize),
            ),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
            onTap: () => _showTextSizeDialog(context, accessibilityProvider),
          ),
          SwitchListTile(
            secondary: const FaIcon(FontAwesomeIcons.adjust),
            title: const Text('High Contrast'),
            subtitle: const Text('Increase contrast for better readability'),
            value: accessibilityProvider.highContrastMode,
            onChanged: (value) {
              accessibilityProvider.toggleHighContrast();
            },
          ),

          const Divider(),

          // Notifications Section
          _buildSectionHeader(context, 'Notifications'),
          SwitchListTile(
            secondary: const FaIcon(FontAwesomeIcons.bell),
            title: const Text('Enable Notifications'),
            subtitle: const Text('Receive reminders and encouragement'),
            value: userDataProvider.enableNotifications,
            onChanged: (value) {
              userDataProvider.setNotificationsEnabled(value);
            },
          ),

          const Divider(),

          // Phone Integration Section
          _buildSectionHeader(context, 'Phone Integration'),
          SwitchListTile(
            secondary: const FaIcon(FontAwesomeIcons.volumeXmark),
            title: const Text('Auto-Mute'),
            subtitle: const Text('Automatically mute during high-anxiety times'),
            value: userDataProvider.autoMuteEnabled,
            onChanged: (value) {
              userDataProvider.setAutoMuteEnabled(value);
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.clock),
            title: const Text('Blocked Time Slots'),
            subtitle: Text(
              userDataProvider.blockedTimeSlots.isEmpty
                  ? 'No blocked times'
                  : '${userDataProvider.blockedTimeSlots.length} time slots blocked',
            ),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
            onTap: () => _showBlockedTimesDialog(context, userDataProvider),
          ),

          const Divider(),

          // Data & Privacy Section
          _buildSectionHeader(context, 'Data & Privacy'),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.shield),
            title: const Text('Privacy Policy'),
            subtitle: const Text('All data stored locally on your device'),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
            onTap: () {
              _showPrivacyDialog(context);
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.trash),
            title: const Text('Clear All Data'),
            subtitle: const Text('Delete all your data from this device'),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
            onTap: () => _showClearDataDialog(context),
          ),

          const Divider(),

          // About Section
          _buildSectionHeader(context, 'About'),
          const ListTile(
            leading: FaIcon(FontAwesomeIcons.circleInfo),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.heart),
            title: const Text('About Phone Calm'),
            subtitle: const Text('Learn more about this app'),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
            onTap: () => _showAboutDialog(context),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  String _getTextSizeLabel(double size) {
    if (size <= 0.8) return 'Small';
    if (size <= 1.0) return 'Normal';
    if (size <= 1.2) return 'Large';
    return 'Extra Large';
  }

  void _showNameDialog(BuildContext context, UserDataProvider provider) {
    final controller = TextEditingController(text: provider.userName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Your Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Name',
            hintText: 'Enter your name',
          ),
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.setUserName(controller.text.trim());
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showTextSizeDialog(
    BuildContext context,
    AccessibilityProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Text Size'),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Sample Text',
                  style: TextStyle(
                    fontSize: 16 * provider.textSize,
                  ),
                ),
                const SizedBox(height: 16),
                Slider(
                  value: provider.textSize,
                  min: 0.8,
                  max: 1.5,
                  divisions: 7,
                  label: _getTextSizeLabel(provider.textSize),
                  onChanged: (value) {
                    provider.setTextSize(value);
                    setState(() {});
                  },
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _showBlockedTimesDialog(
    BuildContext context,
    UserDataProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Blocked Time Slots'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Block certain times when you don\'t want to receive calls.',
            ),
            const SizedBox(height: 16),
            if (provider.blockedTimeSlots.isEmpty)
              const Text('No blocked times yet')
            else
              ...provider.blockedTimeSlots.map(
                (slot) => ListTile(
                  title: Text(slot),
                  trailing: IconButton(
                    icon: const FaIcon(FontAwesomeIcons.trash, size: 16),
                    onPressed: () {
                      provider.removeBlockedTimeSlot(slot);
                    },
                  ),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'Phone Calm is designed with your privacy in mind.\n\n'
            '• All data is stored locally on your device\n'
            '• No data is sent to external servers\n'
            '• No analytics or tracking\n'
            '• No advertisements\n'
            '• Your information never leaves your device\n\n'
            'You can delete all your data at any time from the settings.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'Are you sure you want to delete all your data? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await StorageService.clearAllData();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All data has been cleared'),
                  ),
                );
              }
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Phone Calm'),
        content: const SingleChildScrollView(
          child: Text(
            'Phone Calm is designed to help people manage phone anxiety through:\n\n'
            '• Guided breathing exercises\n'
            '• Practice call simulations\n'
            '• Customizable call scripts\n'
            '• Progress tracking and achievements\n'
            '• Privacy-focused design\n\n'
            'We understand that making phone calls can be challenging. '
            'This app is here to support you on your journey to becoming more confident.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
