import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
        SizedBox(height: 12),
        Text('User Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text('food.lover@example.com'),
        Divider(height: 32),
        ListTile(leading: Icon(Icons.location_on_outlined), title: Text('Delivery Address')),
        ListTile(leading: Icon(Icons.receipt_long_outlined), title: Text('Order History')),
        ListTile(leading: Icon(Icons.settings_outlined), title: Text('Settings')),
      ],
    );
  }
}
