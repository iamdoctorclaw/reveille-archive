import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  int _personalityLevel = 2;
  int _snoozeDuration = 9;
  bool _use24HourTime = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _personalityLevel = prefs.getInt('personalityLevel') ?? 2;
      _snoozeDuration = prefs.getInt('snoozeDuration') ?? 9;
      _use24HourTime = prefs.getBool('use24HourTime') ?? false;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('personalityLevel', _personalityLevel);
    await prefs.setInt('snoozeDuration', _snoozeDuration);
    await prefs.setBool('use24HourTime', _use24HourTime);
  }

  String get _personalityLevelName {
    switch (_personalityLevel) {
      case 1:
        return 'Gentle';
      case 2:
        return 'Moderate';
      case 3:
        return 'Savage';
      case 4:
        return 'Unhinged';
      default:
        return 'Moderate';
    }
  }

  String get _personalityDescription {
    switch (_personalityLevel) {
      case 1:
        return 'Encouraging with light teasing. The friendly version.';
      case 2:
        return 'Standard snark and mild roasts. The default experience.';
      case 3:
        return 'No mercy. Brutal honesty. You asked for it.';
      case 4:
        return 'Chaotic. Absurdist. Possibly concerning. Maximum chaos.';
      default:
        return 'Standard snark and mild roasts.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Personality Section
          _SectionHeader(title: 'Personality'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Personality Level'),
                      Text(
                        _personalityLevelName,
                        style: const TextStyle(color: Colors.orange),
                      ),
                    ],
                  ),
                  Slider(
                    value: _personalityLevel.toDouble(),
                    min: 1,
                    max: 4,
                    divisions: 3,
                    activeColor: Colors.orange,
                    onChanged: (value) {
                      setState(() => _personalityLevel = value.toInt());
                      _saveSettings();
                    },
                  ),
                  Text(
                    _personalityDescription,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'How savage do you want the Sergeant to be?',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Alarm Settings
          _SectionHeader(title: 'Alarm Settings'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  title: const Text('Snooze Duration'),
                  trailing: DropdownButton<int>(
                    value: _snoozeDuration,
                    dropdownColor: Colors.grey[900],
                    items: [5, 9, 10, 15].map((minutes) {
                      return DropdownMenuItem(
                        value: minutes,
                        child: Text('$minutes min'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _snoozeDuration = value);
                        _saveSettings();
                      }
                    },
                  ),
                ),
                SwitchListTile(
                  title: const Text('24-Hour Time'),
                  value: _use24HourTime,
                  activeColor: Colors.orange,
                  onChanged: (value) {
                    setState(() => _use24HourTime = value);
                    _saveSettings();
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Premium Section
          _SectionHeader(title: 'Premium'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.star, color: Colors.yellow),
                  title: const Text('Upgrade to Premium'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // TODO: Show premium upgrade
                  },
                ),
                ListTile(
                  title: const Text('Restore Purchases'),
                  onTap: () {
                    // TODO: Restore purchases
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Unlock all personalities, challenges, and remove ads.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // About Section
          _SectionHeader(title: 'About'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  title: const Text('Version'),
                  trailing: Text(
                    '1.0.0',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ),
                ListTile(
                  title: const Text('Privacy Policy'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () {
                    // TODO: Open privacy policy
                  },
                ),
                ListTile(
                  title: const Text('Terms of Service'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () {
                    // TODO: Open terms
                  },
                ),
                ListTile(
                  title: const Text('Rate REVEILLE'),
                  trailing: const Icon(Icons.star_outline, color: Colors.orange),
                  onTap: () {
                    // TODO: Open app store
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          letterSpacing: 1,
          fontWeight: FontWeight.bold,
          color: Colors.grey[500],
        ),
      ),
    );
  }
}
