import 'package:flutter/material.dart';
import 'package:hello_flutter/pages/pertemuan_1.dart';
import 'package:hello_flutter/pages/pertemuan_2.dart';
import 'package:hello_flutter/pages/pertemuan_3.dart';
import 'package:hello_flutter/pages/pertemuan4/beranda_page.dart';
import 'package:hello_flutter/pages/pertemuan5/view_page.dart';
import 'package:hello_flutter/pages/pertemuan_6.dart';
import 'package:hello_flutter/pages/pertemuan_7.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> daftarTugas = [
      {'title': 'Pertemuan 1', 'subtitle': 'Pengenalan Android'},
      {'title': 'Pertemuan 2', 'subtitle': 'Widget & Button'},
      {'title': 'Pertemuan 3', 'subtitle': 'Activity & Intent'},
      {'title': 'Pertemuan 4', 'subtitle': 'Toast & AlertDialog'},
      {'title': 'Pertemuan 5', 'subtitle': 'ListView Detail'}, 
      {'title': 'Pertemuan 6', 'subtitle': 'Checkbox Menu'},  
      {'title': 'Pertemuan 7', 'subtitle': 'Radiobutton Menu'}, 
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("UTS"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: daftarTugas.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.assignment),
              title: Text(daftarTugas[index]['title']!),
              subtitle: Text(daftarTugas[index]['subtitle']!),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Widget target;

                if (index == 0) {
                  target = const Pertemuan1();
                } else if (index == 1) {
                  target = const Pertemuan2();
                } else if (index == 2) {
                  target = const Pertemuan3();
                } else if (index == 3) {
                  target = const BerandaPage();
                } else if (index == 4) {
                  target = const ViewPage(); 
                } else if (index == 5) {
                  target = const CheckboxPage();
                } else {
                  target = const RadiobuttonPage();
                }

        
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => target),
                );
              },
            ),
          );
        },
      ),
    );
  }
}