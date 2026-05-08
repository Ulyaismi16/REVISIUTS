import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  bool tampilDetail = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      body: SingleChildScrollView(

        child: Column(

          children: [

            Container(

              height: 350,
              width: double.infinity,

              decoration: const BoxDecoration(

                gradient: LinearGradient(

                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,

                  colors: [
                    Colors.purple,
                    Colors.deepPurpleAccent,
                  ],
                ),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  Container(

                    decoration: BoxDecoration(

                      shape: BoxShape.circle,

                      border: Border.all(
                        color: Colors.white,
                        width: 4,
                      ),

                      boxShadow: const [

                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: const CircleAvatar(

                      radius: 65,

                      backgroundImage: AssetImage(
                        "assets/images/foto.jpg",
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(

                    "Ulya Ismi Amhal",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "241011700545",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(

                    "04SIFP009",

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Padding(

              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [

                  buildInfoCard(
                    Icons.school,
                    "Semester",
                    "4",
                    Colors.deepPurple,
                  ),

                  buildInfoCard(
                    Icons.code,
                    "Project",
                    "7",
                    Colors.blue,
                  ),

                  buildInfoCard(
                    Icons.star,
                    "Skill",
                    "Flutter",
                    Colors.orange,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Padding(

              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,

                  minimumSize: const Size(double.infinity, 55),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: () {

                  setState(() {

                    tampilDetail = !tampilDetail;
                  });
                },

                icon: Icon(

                  tampilDetail
                  ? Icons.visibility_off
                  : Icons.visibility,
                ),

                label: Text(

                  tampilDetail
                  ? "Sembunyikan Detail"
                  : "Lihat Selengkapnya",

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (tampilDetail)

            Card(

              margin: const EdgeInsets.all(20),

              elevation: 10,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(

                padding: const EdgeInsets.all(20),

                child: Column(

                  children: const [

                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text("Nama"),
                      subtitle: Text("Ulya Ismi Amhal"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.badge),
                      title: Text("NIM"),
                      subtitle: Text("241011700545"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.class_),
                      title: Text("Kelas"),
                      subtitle: Text("04SIFP009"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.school),
                      title: Text("Jurusan"),
                      subtitle: Text("Sistem informasi"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.phone_android),
                      title: Text("Mata Kuliah"),
                      subtitle: Text("Mobile Programming"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.favorite),
                      title: Text("Hobi"),
                      subtitle: Text("Coding & Design"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoCard(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {

    return Container(

      width: 100,
      height: 110,

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: const [

          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            size: 35,
            color: color,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}