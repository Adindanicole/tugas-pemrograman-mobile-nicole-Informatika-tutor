import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/material_design_controller.dart';
import '../../../routes/app_pages.dart';

class MaterialDesignView extends GetView<MaterialDesignController> {
  const MaterialDesignView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bentuk material design",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.0,
                children: [
                  // untuk item menu
                    _itemGridView(
                    Icon(Icons.star, color: Colors.white, size: 30),
                    Colors.primaries[10 % Colors.primaries.length],
                    Colors.primaries[10 % Colors.primaries.length].withValues(alpha: 0.7),
                    "AppBar",
                    () => Get.toNamed(Routes.APP_BAR),
                  ),

                  _itemGridView(
                    Icon(Icons.ac_unit, color: Colors.white, size: 30),
                    Colors.primaries[5 % Colors.primaries.length],
                    Colors.primaries[5 % Colors.primaries.length].withValues(alpha: 0.7),
                    "MaterialApp",
                    () => Get.toNamed(Routes.MATERIAL_APP),
                  ),

                  _itemGridView(
                    Icon(Icons.access_alarm, color: Colors.white, size: 30),
                    Colors.primaries[1 % Colors.primaries.length],
                    Colors.primaries[1 % Colors.primaries.length].withValues(alpha: 0.7),
                    "Scaffold",
                    () => Get.toNamed(Routes.SCAFFOLD),
                  ),

                  _itemGridView(
                    Icon(Icons.access_time_filled, color: Colors.white, size: 30),
                    Colors.primaries[2 % Colors.primaries.length],
                    Colors.primaries[2 % Colors.primaries.length].withValues(alpha: 0.7),
                    "BottomNavigationBar",
                    () => Get.toNamed(Routes.BOTTOM_NAVIGATION_BAR),
                  ),

                  _itemGridView(
                    Icon(Icons.accessibility, color: Colors.white, size: 30),
                    Colors.primaries[3 % Colors.primaries.length],
                    Colors.primaries[3 % Colors.primaries.length].withValues(alpha: 0.7),
                    "NavigationBar",
                    () => Get.toNamed(Routes.NAVIGATION_BAR),
                  ),

                  _itemGridView(
                    Icon(Icons.accessible, color: Colors.white, size: 30),
                    Colors.primaries[4 % Colors.primaries.length],
                    Colors.primaries[4 % Colors.primaries.length].withValues(alpha: 0.7),
                    "NavigationDraw",
                    () => Get.toNamed(Routes.NAVIGATION_DRAW),
                  ),

                  _itemGridView(
                    Icon(Icons.account_balance, color: Colors.white, size: 30),
                    Colors.primaries[5 % Colors.primaries.length],
                    Colors.primaries[5 % Colors.primaries.length].withValues(alpha: 0.7),
                    "NavigationRail",
                    () => Get.toNamed(Routes.NAVIGATION_RAIL),
                  ),

                  _itemGridView(
                    Icon(Icons.account_balance_wallet, color: Colors.white, size: 30),
                    Colors.primaries[5 % Colors.primaries.length],
                    Colors.primaries[5 % Colors.primaries.length].withValues(alpha: 0.7),
                    "Drawer",
                    () => Get.toNamed(Routes.DRAWER_DRAWER),
                  ),

                  _itemGridView(
                    Icon(Icons.account_balance_wallet, color: Colors.white, size: 30),
                    Colors.primaries[6 % Colors.primaries.length],
                    Colors.primaries[6 % Colors.primaries.length].withValues(alpha: 0.7),
                    "FloatingActionButton",
                    () => Get.toNamed(Routes.FLOATING_ACTION_BUTTON),
                  ),

                  _itemGridView(
                    Icon(Icons.account_box, color: Colors.white, size: 30),
                    Colors.primaries[7 % Colors.primaries.length],
                    Colors.primaries[7 % Colors.primaries.length].withValues(alpha: 0.7),
                    "SnackBar",
                    () => Get.toNamed(Routes.SNACK_BAR),
                  ),

                  _itemGridView(
                    Icon(Icons.account_circle, color: Colors.white, size: 30),
                    Colors.primaries[8 % Colors.primaries.length],
                    Colors.primaries[8 % Colors.primaries.length].withValues(alpha: 0.7),
                    "BottomSheet",
                    () => Get.toNamed(Routes.BUTTON_SHEET),
                  ),

                  _itemGridView(
                    Icon(Icons.account_tree, color: Colors.white, size: 30),
                    Colors.primaries[10 % Colors.primaries.length],
                    Colors.primaries[10 % Colors.primaries.length].withValues(alpha: 0.7),
                    "Card",
                    () => Get.toNamed(Routes.CARD),
                  ),

                  _itemGridView(
                    Icon(Icons.no_accounts, color: Colors.white, size: 30),
                    Colors.primaries[11 % Colors.primaries.length],
                    Colors.primaries[11 % Colors.primaries.length].withValues(alpha: 0.7),
                    "Chip",
                    () => Get.toNamed(Routes.CHIP),
                  ),

                  _itemGridView(
                    Icon(Icons.ad_units, color: Colors.white, size: 30),
                    Colors.primaries[12 % Colors.primaries.length],
                    Colors.primaries[12 % Colors.primaries.length].withValues(alpha: 0.7),
                    "RawChip",
                    () => Get.toNamed(Routes.RAW_CHIP),
                  ),

                  _itemGridView(
                    Icon(Icons.adb, color: Colors.white, size: 30),
                    Colors.primaries[13 % Colors.primaries.length],
                    Colors.primaries[13 % Colors.primaries.length].withValues(alpha: 0.7),
                    "CircularProgressIndicator",
                    () => Get.toNamed(Routes.CIRCULAR_PROGRESS_INDICATOR),
                  ),

                  _itemGridView(
                    Icon(Icons.add, color: Colors.white, size: 30),
                    Colors.primaries[14 % Colors.primaries.length],
                    Colors.primaries[14 % Colors.primaries.length].withValues(alpha: 0.7),
                    "LinearProgressIndicator",
                    () => Get.toNamed(Routes.LINEAR_PROGRESS_INDICATOR),
                  ),

                  _itemGridView(
                    Icon(Icons.add_alert, color: Colors.white, size: 30),
                    Colors.primaries[15 % Colors.primaries.length],
                    Colors.primaries[15 % Colors.primaries.length].withValues(alpha: 0.7),
                    "DatePicker",
                    () => Get.toNamed(Routes.DATE_PICKER),
                  ),

                  _itemGridView(
                    Icon(Icons.accessible_forward, color: Colors.white, size: 30),
                    Colors.primaries[16 % Colors.primaries.length],
                    Colors.primaries[16 % Colors.primaries.length].withValues(alpha: 0.7),
                    "TimePicker",
                    () => Get.toNamed(Routes.TIME_PICKER),
                  ),

                  _itemGridView(
                    Icon(Icons.add_a_photo, color: Colors.white, size: 30),
                    Colors.primaries[17 % Colors.primaries.length],
                    Colors.primaries[17 % Colors.primaries.length].withValues(alpha: 0.7),
                    "Dialog",
                    () => Get.toNamed(Routes.DIALOG),
                  ),

                  _itemGridView(
                    Icon(Icons.add_business, color: Colors.white, size: 30),
                    Colors.primaries[18 % Colors.primaries.length],
                    Colors.primaries[18 % Colors.primaries.length].withValues(alpha: 0.7),
                    "Divider",
                    () => Get.toNamed(Routes.DIVIDER),
                  ),

                  _itemGridView(
                    Icon(Icons.add_a_photo, color: Colors.white, size: 30),
                    Colors.primaries[19 % Colors.primaries.length],
                    Colors.primaries[19 % Colors.primaries.length].withValues(alpha: 0.7),
                    "IconButton",
                    () => Get.toNamed(Routes.ICON_BUTTON),
                  ),

                  _itemGridView(
                    Icon(Icons.abc, color: Colors.white, size: 30),
                    Colors.primaries[20 % Colors.primaries.length],
                    Colors.primaries[20 % Colors.primaries.length].withValues(alpha: 0.7),
                    "MaterialButton",
                    () => Get.toNamed(Routes.MATERIAL_BUTTON),
                  ),

                  _itemGridView(
                    Icon(Icons.add_ic_call_outlined, color: Colors.white, size: 30),
                    Colors.primaries[21 % Colors.primaries.length],
                    Colors.primaries[21 % Colors.primaries.length].withValues(alpha: 0.7),
                    "ListTile",
                    () => Get.toNamed(Routes.LIS_TILE),
                  ),

                  _itemGridView(
                    Icon(Icons.add_chart_outlined, color: Colors.white, size: 30),
                    Colors.primaries[22 % Colors.primaries.length],
                    Colors.primaries[22 % Colors.primaries.length].withValues(alpha: 0.7),
                    "TabBar",
                    () => Get.toNamed(Routes.TAB_BAR),
                  ),

                  _itemGridView(
                    Icon(Icons.add_home_work_outlined, color: Colors.white, size: 30),
                    Colors.primaries[23 % Colors.primaries.length],
                    Colors.primaries[23 % Colors.primaries.length].withValues(alpha: 0.7),
                    "TabBarView",
                    () => Get.toNamed(Routes.TAB_BAR_VIEW),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  }
  // custom widget appbar
   AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "Widget Material Design",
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
            begin: AlignmentGeometry.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }

  // custom widget gridview
  _itemGridView(
    Icon iconKu, // untuk icon
    Color color_1, // untuk warna gradasi
    Color color_2, // untuk warna gradasi
    String isiMenu, // isi menu
    void Function()? onTap, // pindah halaman
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color_1, // color 1
            color_2, // color 2
          ],
        ),
        borderRadius: BorderRadius.circular(8),
      ), 
      child: Center(
      child: GestureDetector(
        onTap: onTap, // untuk pindah
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconKu, // icon
            SizedBox(height: 4),
            Text(
              isiMenu,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      )
    );
  }
