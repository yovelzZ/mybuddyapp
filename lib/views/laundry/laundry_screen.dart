import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../widgets/buddy_character.dart';

class LaundryScreen extends StatefulWidget {
  const LaundryScreen({super.key});

  @override
  State<LaundryScreen> createState() => _LaundryScreenState();
}

class _LaundryScreenState extends State<LaundryScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Animasi bounce agar pergantian baju terasa "kenyal" dan responsif
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playSuccessEffect() {
    _controller.forward().then((_) => _controller.reverse());
  }

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),
      appBar: AppBar(
        title: const Text("Lemari Baju Buddy", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text(
              "Tarik pakaian bersih ke arah Buddy!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.blueGrey),
            ),
          ),
          
          const Spacer(),

          // --- AREA TARGET (BUDDY) ---
          DragTarget<String>(
            onAcceptWithDetails: (details) {
              game.useOutfit(details.data);
              _playSuccessEffect();
              _showToast(context, details.data);
            },
            builder: (context, candidateData, rejectedData) {
              return ScaleTransition(
                scale: _scaleAnimation,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Glow background saat item baju di-hover di atas Buddy
                    if (candidateData.isNotEmpty)
                      Container(
                        width: 280, height: 280,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.5),
                          boxShadow: [BoxShadow(color: Colors.white.withOpacity(0.6), blurRadius: 30)],
                        ),
                      ),
                    
                    // KARAKTER UTAMA (Lottie buddy.json)
                    const BuddyCharacter(),

                    // LAYER BAJU (Diletakkan di atas karakter)
                    _buildOutfitLayer(game.equippedOutfit),
                  ],
                ),
              );
            },
          ),

          const Spacer(),

          // --- AREA LEMARI (INVENTORI) ---
          _buildWardrobe(game),
        ],
      ),
    );
  }

  // Fungsi menaruh visual baju di koordinat yang pas (Area Pinggang/Bawah)
  Widget _buildOutfitLayer(String id) {
    return Positioned(
      bottom: 80, // Sesuaikan angka ini agar pas di pinggang Buddy kamu
      child: IgnorePointer(
        child: _getOutfitVisual(id, size: 100),
      ),
    );
  }

  // Visual Baju: Menggunakan ikon yang sudah diperbaiki namanya (Case Sensitive)
  Widget _getOutfitVisual(String id, {double size = 60}) {
    switch (id) {
      case "basic":
        return Icon(Icons.wb_sunny_rounded, size: size, color: Colors.blue.shade300);
      case "hero":
        // PERBAIKAN: Nama ikon harus shield_moon (huruf kecil)
        return Icon(Icons.shield_moon, size: size, color: Colors.orangeAccent);
      case "cool":
        // PERBAIKAN: Nama ikon harus straighten (huruf kecil)
        return Icon(Icons.straighten, size: size, color: Colors.purpleAccent);
      default:
        return const SizedBox();
    }
  }

  Widget _buildWardrobe(GameProvider game) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 40),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Ganti Pakaian Dalam & Luar:", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: game.ownedOutfits.map((id) => _buildDraggableItem(id)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableItem(String id) {
    return Padding(
      padding: const EdgeInsets.only(right: 25),
      child: Draggable<String>(
        data: id,
        feedback: Material(
          color: Colors.transparent,
          child: Opacity(opacity: 0.8, child: _getOutfitVisual(id, size: 80)),
        ),
        childWhenDragging: Opacity(opacity: 0.2, child: _getOutfitVisual(id)),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: _getOutfitVisual(id),
            ),
            const SizedBox(height: 5),
            Text(id.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _showToast(BuildContext context, String id) {
    String label = id == "basic" ? "Pakaian Dalam" : "Kostum";
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Buddy sekarang memakai $label bersih! ✨"),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.pinkAccent,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}