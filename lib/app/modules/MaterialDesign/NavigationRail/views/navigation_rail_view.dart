import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:informatika_tutor/app/modules/MaterialDesign/NavigationRail/views/SampleNavigationRail.dart';
import '../controllers/navigation_rail_controller.dart';

class NavigationRailView extends GetView<NavigationRailController> {
  const NavigationRailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SampleNavigationRail(),
    );
  }
}
