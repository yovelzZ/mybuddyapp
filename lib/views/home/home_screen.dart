import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../widgets/status_bar.dart';
import '../widgets/buddy_character.dart';
import '../quiz/quiz_screen.dart';
import '../bath/bath_screen.dart';
import '../laundry/laundry_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<GameProvider>(
        builder: (context, game, child) {
          return Stack(
            children: [
              // --- BACKGROUND CERIA ---
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF81D4FA), Color(0xFFE1F5FE)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              
              // LANTAI RUMPUT
              Positioned(
                bottom: 0,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.25,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.green.shade400,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.elliptical(300, 100),
                    ),
                  ),
                ),
              ),

              SafeArea(
                child: Column(
                  children: [
                    // --- HEADER STATUS ---
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildTopStat(Icons.shield_rounded, game.hygiene, Colors.blue),
                          _buildTopBadge("💰 ${game.coins}", Colors.orangeAccent),
                          _buildTopBadge("⭐ Ilmu: ${game.knowledgeLevel}", Colors.purpleAccent),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // --- KARAKTER BUDDY INTERAKTIF ---
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(game.hygiene < 0.4 ? "Huhu, badanku gatal.." : "Hehe! Geli!"),
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Glow effect
                          Container(
                            width: 260,
                            height: 260,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                          // Proteksi jika level ilmu tinggi
                          if (game.isShieldUnlocked) _buildProtectionAura(),
                          
                          // PERBAIKAN: Memanggil BuddyCharacter tanpa parameter hygiene
                          const BuddyCharacter(), 
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // --- SPEECH BUBBLE ---
                    _buildSpeechBubble(game),

                    const Spacer(),

                    // --- NAVIGASI DOCK ---
                    _buildNavigationDock(context, game),
                    
                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // --- WIDGET HELPERS ---

  Widget _buildTopStat(IconData icon, double value, Color color) {
    return Container(
      width: 110,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 5),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.grey[200],
                color: color,
                minHeight: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildSpeechBubble(GameProvider game) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Text(
        game.hygiene < 0.4 ? "Badanku gatal, ayo mandi!" : "Aku senang menjaga tubuhku!",
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ),
    );
  }

  Widget _buildNavigationDock(BuildContext context, GameProvider game) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _dockItem(Icons.shopping_bag_rounded, "Toko", Colors.green, () => _openShop(context, game)),
          _dockItem(Icons.wash_rounded, "Basuh", Colors.cyan, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const BathScreen()));
          }),
          _dockItem(Icons.checkroom_rounded, "Baju", Colors.pinkAccent, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const LaundryScreen()));
          }),
          _dockItem(Icons.psychology_rounded, "Kuis", Colors.purpleAccent, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen()));
          }),
        ],
      ),
    );
  }

  Widget _dockItem(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: color.withOpacity(0.2),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildProtectionAura() {
    return Container(
      width: 240, height: 240,
      decoration: BoxDecoration(
        shape: BoxShape.circle, 
        border: Border.all(color: Colors.blueAccent.withOpacity(0.5), width: 4),
      ),
    );
  }

  void _openShop(BuildContext context, GameProvider game) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Toko Koin", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.soap, color: Colors.blue),
              title: const Text("Sabun Wangi"),
              trailing: ElevatedButton(
                onPressed: game.hasSpecialSoap ? null : () => game.buySpecialSoap(),
                child: Text(game.hasSpecialSoap ? "Milikmu" : "100💰"),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.star, color: Colors.orange),
              title: const Text("Baju Pahlawan"),
              trailing: ElevatedButton(
                onPressed: game.ownedOutfits.contains("hero") ? null : () => game.buyOutfit("hero", 200),
                child: Text(game.ownedOutfits.contains("hero") ? "Milikmu" : "200💰"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}