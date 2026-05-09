import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart';
import '../../providers/game_provider.dart';

class BuddyCharacter extends StatelessWidget {
  const BuddyCharacter({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();
    bool isDirty = game.hygiene < 0.4;

    return Center(
      child: ColorFiltered(
        // Efek Visual: Jika kotor, karakter jadi agak kusam/gelap
        colorFilter: isDirty 
            ? const ColorFilter.mode(Colors.grey, BlendMode.modulate)
            : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
        child: Lottie.asset(
          game.animationPath, // Mengarah ke assets/animations/buddy.json
          width: 250,
          height: 250,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Placeholder jika file belum didownload/salah nama
            return const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.face, size: 100, color: Colors.orange),
                Text("File buddy.json belum ada", style: TextStyle(fontSize: 12)),
              ],
            );
          },
        ),
      ),
    );
  }
}