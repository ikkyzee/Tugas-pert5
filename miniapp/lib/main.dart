import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini App',
      theme: ThemeData(
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            fontFamily: 'Poppins',
            color: Colors.black87,
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          titleTextStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Picture
            Container(
              child: Container(
                 width: 200,
                 height: 300,
                   decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20), // sudut agak melengkung
                    image: const DecorationImage(
                    image: AssetImage('assets/images/myphoto.jpg'),
                    fit: BoxFit.cover, // agar foto memenuhi kotak
                    ),
                  
                    boxShadow:[
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.4),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                   ),
                ),
            
            ),
            const SizedBox(height: 16),

            // Name and Job
            const Text(
              "Rizky Arya Aditya",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Programmer",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),

            // Row with Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.email, color: Colors.blueAccent),
                SizedBox(width: 6),
                Text("rizkyardit2002@gmail.com"),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.phone, color: Colors.blueAccent),
                SizedBox(width: 6),
                Text("+62 813 xxxx xx90"),
              ],
            ),
            const SizedBox(height: 25),

            // Info Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.school, color: Colors.blueAccent),
                    title: Text("Education"),
                    subtitle: Text("Universitas Teknologi Bandung"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.location_on, color: Colors.blueAccent),
                    title: Text("Location"),
                    subtitle: Text("Bandung, Indonesia"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.favorite, color: Colors.redAccent),
                    title: Text("Hobbies"),
                    subtitle: Text("Coding, Music, and Game"),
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
