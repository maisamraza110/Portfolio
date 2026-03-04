import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Book Ride')),
    body: ListView(
      children: const [
        ListTile(title: Text('Map View + Destination Entry')),
        ListTile(title: Text('Fare Estimation')),
        ListTile(title: Text('Live Tracking')),
        ListTile(title: Text('Ride History / Payment / Rating')),
      ],
    ),
  );
}
