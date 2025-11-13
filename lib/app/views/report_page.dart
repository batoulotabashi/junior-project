import 'package:firstapp/app/controllers/home_controller.dart';
import 'package:firstapp/app/widgets/report_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ReportPage extends StatelessWidget {
final HomeController ctrl = Get.find();
@override
Widget build(BuildContext context) {
return SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text('Report', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
const SizedBox(height: 16),
_vitalCard(),
const SizedBox(height: 12),
_smallStatsRow(),
const SizedBox(height: 16),
const Text('Latest Report', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
const SizedBox(height: 12),
Obx(() => Column(children: ctrl.reports.map((r) => ReportTile(item: r)).toList())),
],
),
);
}
Widget _vitalCard() {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
),
child: Row(
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text('Heart Rate', style: TextStyle(color: Colors.grey)),
const SizedBox(height: 8),
Row(
children: [
Text('${ctrl.heartRate.value}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
const SizedBox(width: 8),
const Text('bpm', style: TextStyle(color: Colors.grey)),
],
),
],
),
),
const Icon(Icons.show_chart, size: 42, color: Colors.blue),
],
),
);
}
Widget _smallStatsRow() {
return Row(
children: [
Expanded(child: _tinyCard(Icons.bloodtype, 'Blood Group', ctrl.bloodGroup.value)),
const SizedBox(width: 10),
Expanded(child: _tinyCard(Icons.scale, 'Weight', '${ctrl.weight.value} kg')),
],
);
}


Widget _tinyCard(IconData icon, String title, String value) {
return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(12),
boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
),
child: Row(
children: [
Container(
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
child: Icon(icon),
),
const SizedBox(width: 8),
Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(title, style: const TextStyle(color: Colors.grey)),
const SizedBox(height: 6),
Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
],
)
],
),
);
}
}