import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class Pertemuan3 extends StatefulWidget {
  const Pertemuan3({super.key});

  @override
  State<Pertemuan3> createState() => _Pertemuan3State();
}

class _Pertemuan3State extends State<Pertemuan3> {

  int _currentIndex = 0;

 
  final List<Widget> _pages = [
    Container(color: Colors.red),             
    Container(color: Colors.blueAccent),      
    Container(color: const Color(0xFF607D8B)),
    Container(color: Colors.grey),             
    Container(color: Colors.greenAccent),     
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 3'),
        backgroundColor: Colors.blue,
      ),
    
      body: _pages[_currentIndex],
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
        
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text('Beranda'),
            selectedColor: Colors.red,
          ),
       
          SalomonBottomBarItem(
            icon: const Icon(Icons.calendar_month),
            title: const Text('Kalendar'),
            selectedColor: Colors.blueAccent,
          ),
    
          SalomonBottomBarItem(
            icon: const Icon(Icons.approval_rounded),
            title: const Text('Maps'),
            selectedColor: const Color(0xFF607D8B),
          ),
       
          SalomonBottomBarItem(
            icon: const Icon(Icons.search),
            title: const Text('Search'),
            selectedColor: Colors.grey,
          ),
   
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text('Profile'),
            selectedColor: Colors.greenAccent,
          ),
        ],
      ),
    );
  }
}