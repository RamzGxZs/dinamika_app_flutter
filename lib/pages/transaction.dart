import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/widgets/modern_app_bar.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ModernAppBar(
        title: 'Transactions',
        subtitle: 'Track & manage',
      ),
      body: Center(child: Text("Transaction Page")),
    );
  }
}
