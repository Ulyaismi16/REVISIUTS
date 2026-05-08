import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart'; 
import 'package:simple_alert_dialog/simple_alert_dialog.dart'; 
import 'package:hello_flutter/pages/pertemuan4/profile_page.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  
  int currentPage = 0; 

  
  final List<Widget> _pages = [
    const BerandaContent(), 
    const ProfilePage(), 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent, 
        title: const Text("Pertemuan 4"), 
      ),
      body: _pages[currentPage], 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        onTap: (index) {
          setState(() {
            currentPage = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}


class BerandaContent extends StatelessWidget {
  const BerandaContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          const SizedBox(height: 10),
          InkWell(
            onTap: () {
              SimpleAlertDialog.show(
                context,
                assetImagepath: AnimatedImage.confirm,
                buttonsColor: Colors.green,
                title: AlertTitleText("Apakah kamu yakin?"),
                content: AlertContentText("Apakah kamu ingin menambahkan data"),
                onConfirmButtonPressed: (ctx) {
                  CherryToast.success(
                    inheritThemeColors: true,
                    title: const Text("Berhasil menambahkan data!"),
                    borderRadius: 0,
                  ).show(context);
                  Navigator.pop(context);
                },
              );
            },
            child: _buildMenuCard("Submit", Colors.green),
          ),

      
          const SizedBox(height: 10),
          InkWell(
            onTap: () {
              SimpleAlertDialog.show(
                context,
                assetImagepath: AnimatedImage.warning,
                buttonsColor: Colors.green,
                title: AlertTitleText("Apakah kamu yakin?"),
                content: AlertContentText("Apakah kamu ingin menghapus data"),
                onConfirmButtonPressed: (ctx) {
                  CherryToast.success(
                    inheritThemeColors: true,
                    title: const Text("Berhasil menghapus data!"),
                    borderRadius: 0,
                  ).show(context);
                  Navigator.pop(context);
                },
              );
            },
            child: _buildMenuCard("Delete", Colors.red),
          ),

          
          const SizedBox(height: 10),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("AlertDialog"),
                  content: const Text("Ini Alert Dialog"),
                  contentPadding: const EdgeInsets.all(20),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text("Tutup"),
                    ),
                  ],
                ),
              );
            },
            child: _buildMenuCard("Show Dialog", Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(String text, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      width: 150, 
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.normal,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}