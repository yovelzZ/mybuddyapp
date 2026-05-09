import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // Fungsi jika jawaban benar
  void _handleCorrectAnswer() {
    // 1. Tambah koin dan ilmu di Provider
    context.read<GameProvider>().tambahPengetahuan();

    // 2. Tampilkan dialog sukses
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Hebat! ⭐", textAlign: TextAlign.center),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 80),
            SizedBox(height: 15),
            Text(
              "Jawabanmu benar!\nKamu belajar hal baru dan mendapatkan 50 koin.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Tutup Dialog
                Navigator.pop(context); // Kembali ke Beranda
              },
              child: const Text("Lihat Koin Saya"),
            ),
          )
        ],
      ),
    );
  }

  // Fungsi jika jawaban salah
  void _handleWrongAnswer() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Ayo coba lagi! Baca pertanyaannya pelan-pelan ya."),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        title: const Text("Kuis Area Rahasia"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Uji Pengetahuanmu!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            // Kartu Soal
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: const Column(
                children: [
                  Text(
                    "Siapa saja yang boleh melihat atau menyentuh area privatmu saat kamu mandi atau ganti baju?",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 20),
                  Icon(Icons.security_rounded, size: 60, color: Colors.purple),
                ],
              ),
            ),
            
            const SizedBox(height: 40),

            // Pilihan Jawaban
            _quizOption(
              "A. Teman bermain", 
              Colors.orange, 
              _handleWrongAnswer
            ),
            _quizOption(
              "B. Orang asing", 
              Colors.red, 
              _handleWrongAnswer
            ),
            _quizOption(
              "C. Hanya diriku sendiri", 
              Colors.green, 
              _handleCorrectAnswer
            ),
          ],
        ),
      ),
    );
  }

  // Widget Tombol Pilihan yang Responsif
  Widget _quizOption(String text, Color color, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3), 
                blurRadius: 5, 
                offset: const Offset(0, 3)
              )
            ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 18, 
                fontWeight: FontWeight.bold
              ),
            ),
          ),
        ),
      ),
    );
  }
}