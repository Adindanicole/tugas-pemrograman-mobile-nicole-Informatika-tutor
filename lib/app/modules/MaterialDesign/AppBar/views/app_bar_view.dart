import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_bar_controller.dart';

class AppBarView extends GetView<AppBarController> {
  const AppBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Obx(() => controller.buildAppBar()),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          const Text(
            'AppBar Examples',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          /// ChoiceChip
          Obx(() => Wrap(
                spacing: 8,
                children: List.generate(
                  controller.appBarTypes.length,
                  (index) => ChoiceChip(
                    label: Text(controller.appBarTypes[index]),
                    selected: controller.selectedIndex.value == index,
                    onSelected: (val) {
                      if (val) controller.selectAppBar(index);
                    },
                  ),
                ),
              )),

          const SizedBox(height: 16),

          Expanded(
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (_, i) => ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text('Item ${i + 1}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
