import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../widgets/buddy_character.dart';

class BathScreen extends StatefulWidget {
  const BathScreen({super.key});

  @override
  State<BathScreen> createState() => _BathScreenState();
}

class _BathScreenState extends State<BathScreen> {
  double _cleanProgress = 0.0;
  bool _isFinished = false;

  void _handleScrubbing() {
    if (_isFinished) return;
    setState(() {
      _cleanProgress += 0.02;
      if (_cleanProgress >= 1.0) {
        _cleanProgress = 1.0;
        _isFinished = true;
        context.read<GameProvider>().basuhAreaPrivat();
        _autoBack();
      }
    });
  }

  void _autoBack() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA),
      appBar: AppBar(title: const Text("Ayo Bersihkan Buddy!"), backgroundColor: Colors.transparent),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: LinearProgressIndicator(
              value: _cleanProgress,
              minHeight: 15,
              borderRadius: BorderRadius.circular(10),
              color: Colors.cyan,
            ),
          ),
          const Spacer(),
          
          // AREA INTERAKSI GOSOK
          GestureDetector(
            onPanUpdate: (details) => _handleScrubbing(),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Karakter Buddy Utama
                const BuddyCharacter(),

                // Overlay Kuman Hijau (Makin bersih makin pudar)
                if (!_isFinished)
                  Opacity(
                    opacity: (1.0 - _cleanProgress).clamp(0.0, 1.0),
                    child: const Icon(Icons.coronavirus_rounded, size: 250, color: Colors.green),
                  ),
                
                // Efek Air/Gelembung saat digosok
                if (_cleanProgress > 0 && !_isFinished)
                  ...List.generate(3, (i) => _buildBubbles(i)),

                // Efek Berhasil
                if (_isFinished)
                  const Icon(Icons.auto_awesome, size: 280, color: Colors.yellowAccent),
              ],
            ),
          ),
          
          const Spacer(),
          _buildInfoCard(),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildBubbles(int i) {
    return const Positioned(
      child: Icon(Icons.bubble_chart, color: Colors.white, size: 50),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: const Text(
        "Gunakan air bersih untuk membasuh area privat dari depan ke belakang ya!",
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}