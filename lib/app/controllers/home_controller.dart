import 'package:firstapp/app/models/appointment_model.dart';
import 'package:firstapp/app/models/report_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeController extends GetxController {
var selectedIndex = 0.obs;


final heartRate = 96.obs;
final bloodGroup = 'A+'.obs;
final weight = 80.obs;


final appointments = <Appointment>[].obs;
final reports = <ReportItem>[].obs;


@override
void onInit() {
super.onInit();


appointments.addAll([
Appointment(
day: 'Tue',
date: '12',
time: '09:30 AM',
doctor: 'Dr. Mim Akhter',
description: 'Depression',
),
Appointment(
day: 'Wed',
date: '13',
time: '11:00 AM',
doctor: 'Dr. Sara Ali',
description: 'General Checkup',
),
]);


reports.addAll([
ReportItem(title: 'General Health', subtitle: '8 files', icon: Icons.description),
ReportItem(title: 'Diabetes', subtitle: '4 files', icon: Icons.insights),
]);
}


void changeTab(int index) => selectedIndex.value = index;
}