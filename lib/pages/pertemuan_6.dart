import 'package:flutter/material.dart';

import 'package:hello_flutter/pages/pertemuan4/profile_page.dart';

class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});

  @override
  State<CheckboxPage> createState() => _CheckboxPageState();
}

class _CheckboxPageState extends State<CheckboxPage> {

  int _currentIndex = 0;

 
  bool Minuman = false;
  bool Makanan = false;

  
  List menu = [];

  
  void updateMenu() {
    menu.clear();
    if (Minuman == true) {
      menu.addAll(['Teh Manis', 'Kopi', 'Air Mineral']);
    }
    if (Makanan == true) {
      menu.addAll(['Nasi Goreng', 'Kwetiau Goreng', 'Mie Tek-Tek']);
    }
  }

  @override
  Widget build(BuildContext context) {
  
    final List<Widget> _pages = [
   
      Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Menu Restoku',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            Card(
              child: SizedBox(
                height: 70,
                width: 250,
                child: Row(
                  children: [
                    Checkbox(
                      value: Minuman,
                      onChanged: (value) {
                        setState(() {
                          Minuman = !Minuman;
                          updateMenu();
                        });
                      },
                      activeColor: Colors.lightBlueAccent,
                      checkColor: Colors.black,
                    ),
                    const SizedBox(width: 10),
                    Image.asset('assets/images/minuman.jpg'),
                    const SizedBox(width: 15),
                    const Text('Minuman', style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: SizedBox(
                height: 70,
                width: 250,
                child: Row(
                  children: [
                    Checkbox(
                      value: Makanan,
                      onChanged: (value) {
                        setState(() {
                          Makanan = !Makanan;
                          updateMenu();
                        });
                      },
                      activeColor: Colors.lightBlueAccent,
                      checkColor: Colors.black,
                    ),
                    const SizedBox(width: 10),
                    Image.asset('assets/images/makanan.jpg'),
                    const SizedBox(width: 15),
                    const Text('Makanan', style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Menu :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 15),
            Wrap(
              children: [
                for (var item in menu) Text('$item ,'),
              ],
            ),
          ],
        ),
      ),
    
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 0 ? "Pertemuan 6" : "Profile"),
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
            label: 'Check Box',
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