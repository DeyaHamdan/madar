import 'package:flutter/material.dart';

class PaymentsScreen extends StatelessWidget {
  final String missionId;

  const PaymentsScreen({super.key, required this.missionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Payments Screen for Mission: $missionId'),
      ),
    );
  }
}
