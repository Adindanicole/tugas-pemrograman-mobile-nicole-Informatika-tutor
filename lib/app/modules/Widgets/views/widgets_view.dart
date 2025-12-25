import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:informatika_tutor/app/modules/BasicWidget/views/basic_widget_view.dart';
import 'package:informatika_tutor/app/modules/InputForms/views/input_forms_view.dart';
import 'package:informatika_tutor/app/modules/LayoutStructure/views/layout_structure_view.dart';
import 'package:informatika_tutor/app/modules/MaterialDesign/views/material_design_view.dart';
import 'package:informatika_tutor/app/modules/ScrollingList/views/scrolling_list_view.dart';
import '../controllers/widgets_controller.dart';

class WidgetsView extends GetView<WidgetsController> {
  const WidgetsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Praktikum Widgetss",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              // a. Menu Material Design
              _listTile(
                Icons.accessibility,
                const Color.fromARGB(138, 100, 255, 219),
                Text('Material Design'),
                Text("Contoh widget Material Design"),
                () {
                  Get.to(MaterialDesignView());
                },
              ),

              // b. Menu Basic Widget
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(255, 255, 180, 100),
                const Text('Basic Widget'),
                const Text(
                  "Contoh widget Material Design",
                ), // Subtitle dari gambar
                () {
                  Get.to(() => BasicWidgetView());
                },
              ),

              // c. Menu Layout & Structure
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(255, 118, 255, 100),
                const Text('Layout & Structure'),
                const Text("Contoh widget Layout & Structure"),
                () {
                  Get.to(() => LayoutStructureView());
                },
              ),

              // d. Menu Input & Forms
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(251, 255, 100, 100),
                const Text('Input & Forms'),
                const Text("Contoh widget Input dan form"),
                () {
                  Get.to(() => InputFormsView());
                },
              ),

              // e. Menu Scrolling & List
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(255, 255, 100, 232),
                const Text('Scrolling & List'),
                const Text("Contoh widget Scrolling & List"),
                () {
                  Get.to(() => ScrollingListView());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // untuk app bar
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "Mobile Programing",
        style: TextStyle(color: Colors.white),
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),

      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.blue],
            begin: Alignment.bottomLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Get.snackbar('hai', 'Anda tap icon favotite');
          },
          icon: const Icon(Icons.favorite, color: Colors.white),
        ),
      ],
    );
  }

  Widget _listTile(
    IconData icon,
    Color color,
    Widget title,
    Widget subtitle,

    // 1. TAMBAHKAN FUNGSI CALLBACK SEBAGAI ARGUMEN
    void Function()? onTap,
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(icon, color: Colors.white),
      ),
      subtitle: subtitle,
      title: title,
      trailing: const Icon(Icons.arrow_forward_ios, color: Color.fromARGB(255, 0, 0, 0)),

      // 2. GUNAKAN ARGUMEN onTAP DI SINI
      onTap: onTap,
    );
  }
}
