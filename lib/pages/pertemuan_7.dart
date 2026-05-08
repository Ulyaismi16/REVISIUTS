import 'package:flutter/material.dart';

import 'package:hello_flutter/pages/pertemuan4/profile_page.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  State<RadiobuttonPage> createState() => _RadiobuttonPageState();
}

class _RadiobuttonPageState extends State<RadiobuttonPage> {

  int _currentIndex = 0;
  String selectedMenu = 'Belum Ada Pilihan';

  @override
  Widget build(BuildContext context) {

    final List<Widget> _pages = [

      Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Text('Pilih Jenis Kelamin: $selectedMenu', 
                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 20),
   
            buildRadioButton('Laki-Laki', Icons.male),
            
            const SizedBox(height: 20),
      
            buildRadioButton('Perempuan', Icons.female),
          ],
        ),
      ),
 
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 0 ? "Pertemuan 7" : "Profile"),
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
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget buildRadioButton(String value, IconData icon) {
    return SizedBox(
      width: 250, 
      child: RadioMenuButton(
        value: value,
        groupValue: selectedMenu,
        onChanged: (selectedValue) {
          setState(() => selectedMenu = selectedValue!);
        },
        style: ButtonStyle(
          shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          elevation: const MaterialStatePropertyAll(2),
          backgroundColor: const MaterialStatePropertyAll(Colors.white),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Icon(icon),
            const SizedBox(width: 10),
            Text(value),
          ],
        ),
      ),
    );
  }
}