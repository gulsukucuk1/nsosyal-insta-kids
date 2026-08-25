import 'dart:async';
import 'package:flutter/material.dart';

class KidsHomePage extends StatefulWidget {
  const KidsHomePage({super.key});

  @override
  State<KidsHomePage> createState() => _KidsHomePageState();
}

class _KidsHomePageState extends State<KidsHomePage> {
  int _remainingSeconds = 10; // Test için 10 saniyelik Süre Freni
  Timer? _timer;
  bool _isTimeUp = false;

  @override
  void initState() {
    super.initState();
    _startBreakTimer();
  }

  void _startBreakTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _timer?.cancel();
        setState(() {
          _isTimeUp = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isTimeUp ? Colors.orange[100] : const Color(0xFFFEE1E8), // Pastel UI
      appBar: AppBar(
        title: const Text('N\'Sosyal Kids 🎈', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFB0E0E6),
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: _isTimeUp ? _buildTimeBreakScreen() : _buildKidsFeed(),
    );
  }

  // Akış Ekranı
  Widget _buildKidsFeed() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.timer, color: Colors.purple),
                const SizedBox(width: 8),
                Text(
                  'Süre Freni: $_remainingSeconds sn',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (context, index) {
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.pink[200],
                              child: Text('Ç${index + 1}'),
                            ),
                            const SizedBox(width: 10),
                            Text('Çocuk Kullanıcı ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Icon(Icons.palette, size: 50, color: Colors.indigoAccent),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text('Günün güvenli içerik paylaşımı ✨'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Süre Freni Uyarısı (Gamification Motoru)
  Widget _buildTimeBreakScreen() {
    return Center(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.self_improvement, size: 100, color: Colors.deepOrange),
          const SizedBox(height: 20),
          const Text(
            'Süre Freni Devrede! 🛑',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepOrange),
          ),
          const SizedBox(height: 12),
          const Text(
            'Harika vakit geçirdin! Gözlerini dinlendirmek için biraz ara verme zamanı.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _remainingSeconds = 10;
                _isTimeUp = false;
              });
              _startBreakTimer();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple[300],
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: const Text('Mola Bitti, Devam Et', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}