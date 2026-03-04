import 'package:flutter/material.dart';

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Driver Dashboard')),
    body: ListView(
      children: const [
        SwitchListTile(value: true, onChanged: null, title: Text('Availability Toggle')),
        ListTile(title: Text('Receive Ride Requests / Accept-Reject')),
        ListTile(title: Text('Navigation + Start/End Ride')),
        ListTile(title: Text('Earnings + Ride History + Documents Upload')),
      ],
    ),
  );
}
