import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child:Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Text(
                "Modul Praktikum Universitas matana",
                style: TextStyle(
                  fontSize: 16,
                   fontWeight: FontWeight.w600),
            ),

            _listTile(
              Icons.android_sharp,
               Colors.tealAccent, 
               Text("Widgets"),  
               Text("Contoh widget di flutter"),
               () {
                Get.toNamed('/widgets'); //di alihkan ke page widget
               } // on tap
            ),
            _listTile(
              Icons.adb,
               Colors.blueAccent, 
               Text("Api Integration"),  
               Text("Contoh Latihan Web service"),
               () {
                Get.toNamed('/api-integration'); //di alihkan ke page widget
               } // on tap
            ),
            _listTile(
              Icons.ads_click,
               Colors.redAccent, 
               Text("Local Storage"),  
               Text("Contoh Latihan Penyimaan Dilokal"),
               () {
                Get.toNamed('/local-storage'); //di alihkan ke page widget
               } // on tap
            ),
            _listTile(
              Icons.agriculture_sharp,
               Colors.greenAccent, 
               Text("Device Feature"),  
               Text("Contoh Latihan Mengakses Hardware"),
               () {
                Get.toNamed('/device-features'); //di alihkan ke page widget
               } // on tap
            ),
            _listTile(
              Icons.bolt,
               Colors.yellowAccent, 
               Text("Project Base"),  
               Text("Contoh latihan studi kasus"),
               () {
                Get.toNamed('/study-case'); //di alihkan ke page widget
               } // on tap
            ),
            

            ],
          ),
          ),
      )
    );
  }

  // untuk app bar
AppBar _buildAppBar() {
  return AppBar(
    title: const Text(
      "Mobile Programming",
      style: TextStyle(color: Colors.white),
    ),
    centerTitle: true,

    // penting agar gradient kelihatan
    backgroundColor: Colors.transparent,

    // hilangkan shadow
    elevation: 0,

    // warna icon default
    iconTheme: const IconThemeData(color: Colors.white),

    flexibleSpace: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    ),

    actions: [
      IconButton(
        onPressed: () {
          // Tambahkan aksi Anda di sini
          Get.snackbar('Hai', 'Anda tap icon Favorite');
        },
        icon: const Icon(
          Icons.favorite,
          color: Colors.white, // warna icon favorite
        ),
      ),
    ],
  );
}

// untuk list tile
// untuk list tile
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
    trailing: const Icon(
      Icons.arrow_forward_ios,
      color: Color.fromARGB(255, 3, 3, 3),
    ),

    // 2. GUNAKAN ARGUMEN onTAP DI SINI
    onTap: onTap,
  );
}


}
