import 'package:firstapp/app/models/appointment_model.dart';
import 'package:flutter/material.dart';

class AppointmentCard extends StatelessWidget {
final Appointment appointment;
const AppointmentCard({required this.appointment});


@override
Widget build(BuildContext context) {
return Container(
width: 260,
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
),
padding: const EdgeInsets.all(12),
child: Row(
children: [
Container(
width: 56,
decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(12)),
padding: const EdgeInsets.all(8),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(appointment.date, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue)),
Text(appointment.day, style: const TextStyle(color: Colors.grey)),
],
),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(appointment.time, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.bold)),
const SizedBox(height: 6),
Text(appointment.doctor, style: const TextStyle(fontWeight: FontWeight.bold)),
const SizedBox(height: 4),
Text(appointment.description, style: const TextStyle(color: Colors.grey)),
],
),
)
],
),
);
}
}