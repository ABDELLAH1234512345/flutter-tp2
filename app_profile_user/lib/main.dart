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
      home: Scaffold(
        appBar: AppBar(title: const Text('Profil Utilisateur')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/profile.jpg'),
                // Uncomment below and remove AssetImage above if no asset:
                // backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
                onBackgroundImageError: (_, __) {}, // Prevent error crash
              ),
              const SizedBox(height: 15),
              const Text(
                'Hanae SBAI',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Développeuse Flutter',
                style: TextStyle(color: Colors.black54, fontSize: 16),
              ),
              const SizedBox(height: 15),
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.phone, color: Colors.blueAccent),
                  title: const Text('+212 600 000 000'),
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.email, color: Colors.redAccent),
                  title: const Text('hanae@example.com'),
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.home, color: Colors.green),
                  title: const Text('123, Rue de la Liberté, Casablanca'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
