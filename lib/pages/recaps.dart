import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/widgets/modern_app_bar.dart';

class RecapsPage extends StatelessWidget {
  const RecapsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ModernAppBar(
        title: 'Recaps',
        subtitle: 'Summary & reports',
      ),
      body: Center(child: Text("RecapsPage")),
    );
  }
}
