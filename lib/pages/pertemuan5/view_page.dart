import 'package:flutter/material.dart';
import 'package:hello_flutter/pages/pertemuan5/pertemuan_page.dart';
import 'package:hello_flutter/pages/pertemuan4/profile_page.dart';

class ViewPage extends StatefulWidget {
  const ViewPage({super.key});

  @override
  State<ViewPage> createState() => _ViewPageState();
}

class _ViewPageState extends State<ViewPage> {

  int _currentIndex = 0;

  List<Pertemuan> pertemuan = [
    Pertemuan(title: 'Pertemuan 1', subtitle: 'Pengenalan Android'),
    Pertemuan(title: 'Pertemuan 2', subtitle: 'Widget & Button'),
    Pertemuan(title: 'Pertemuan 3', subtitle: 'Activity & Intent'),
    Pertemuan(title: 'Pertemuan 4', subtitle: 'Toast & AlertDialog'),
    Pertemuan(title: 'Pertemuan 5', subtitle: 'ListView'),
    Pertemuan(title: 'Pertemuan 6', subtitle: 'Checkbox'),
    Pertemuan(title: 'Pertemuan 7', subtitle: 'Radio Button'),
  ];

  @override
  Widget build(BuildContext context) {
    
    final List<Widget> _pages = [
     
      ListView.builder(
        itemCount: pertemuan.length,
        itemBuilder: (context, index) {
          final Pertemuan data = pertemuan[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.list),
              title: Text(data.title),
              subtitle: Text(data.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => PertemuanPage(pertemuan: data)),
                );
              },
            ),
          );
        },
      ),
    
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 0 ? "Pertemuan 5" : "Profile"),
        backgroundColor: Colors.blueAccent,
      ),
  
      body: _pages[_currentIndex],
      
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; 
          });
        },
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'List',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;
  Pertemuan({required this.title, required this.subtitle});
}