import 'package:flutter/material.dart';

class ServiceTile extends StatelessWidget {
final IconData icon;
final String label;
const ServiceTile({required this.icon, required this.label});


@override
Widget build(BuildContext context) {
return Column(
children: [
Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)]),
child: Icon(icon, size: 22, color: Colors.blue),
),
const SizedBox(height: 6),
Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey))
],
);
}
}