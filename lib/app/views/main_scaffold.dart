import 'package:firstapp/app/controllers/home_controller.dart';
import 'package:firstapp/app/views/home_page.dart';
import 'package:firstapp/app/views/report_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class MainScaffold extends StatelessWidget {
  final HomeController ctrl = Get.find();

  final pages = [HomePage(), SizedBox(), ReportPage(), SizedBox()];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: SafeArea(child: pages[ctrl.selectedIndex.value]),
        bottomNavigationBar: _bottomNav(),
      ),
    );
  }

  Widget _bottomNav() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(4, (i) {
            final icons = [
              Icons.home,
              Icons.calendar_today,
              Icons.article,
              Icons.notifications,
            ];
            final labels = ['Home', 'Schedule', 'Report', 'Notifications'];
            final selected = ctrl.selectedIndex.value == i;
            return GestureDetector(
              onTap: () => ctrl.changeTab(i),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icons[i],
                    size: 22,
                    color: selected ? Colors.blue : Colors.grey,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 11,
                      color: selected ? Colors.blue : Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
