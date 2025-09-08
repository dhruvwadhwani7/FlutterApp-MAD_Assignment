import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final Map<String, bool> _settings = {
    'Notifications': true,
    'Dark Mode': false,
    'Privacy': true,
    'Sound': true,
    'Email Updates': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Settings',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        itemCount: _settings.length,
        itemBuilder: (context, index) {
          final key = _settings.keys.elementAt(index);
          return ListTile(
            title: Text(key),
            trailing: Switch(
              value: _settings[key]!,
              onChanged: (bool value) {
                setState(() {
                  _settings[key] = value;
                });
              },
            ),
          );
        },
      ),
    );
  }
}