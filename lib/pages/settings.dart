import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/widgets/modern_app_bar.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ModernAppBar(
        title: 'Settings',
        subtitle: 'Customize your app',
      ),
      body: Center(child: Text("Settings Page")),
    );
  }
}
