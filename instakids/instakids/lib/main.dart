import 'package:flutter/material.dart';
import 'features/kids_mode/kids_home_page.dart';
import 'features/adult_mode/adult_home_page.dart';

void main() {
  runApp(const InstaKidsApp());
}

class InstaKidsApp extends StatelessWidget {
  const InstaKidsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Insta Kids Platform',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ModeSelectionPage(),
    );
  }
}

class ModeSelectionPage extends StatelessWidget {
  const ModeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giriş / Doğrulama')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const KidsHomePage()),
                );
              },
              child: const Text('Çocuk Moduna Geç'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdultHomePage()),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
              child: const Text('Yetişkin Moduna Geç (ZKP Test)', style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}