class QuizModel {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String? imageAsset; // Untuk soal bergambar

  QuizModel({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    this.imageAsset,
  });
}

// Data Dummy untuk testing
List<QuizModel> dummyQuizzes = [
  QuizModel(
    question: "Bagian tubuh mana yang tidak boleh disentuh orang asing?",
    options: ["Tangan", "Kaki", "Area yang tertutup baju dalam"],
    correctAnswerIndex: 2,
  ),
  QuizModel(
    question: "Kapan kita harus mengganti celana dalam?",
    options: ["Seminggu sekali", "Setiap habis mandi", "Kalau disuruh Ibu saja"],
    correctAnswerIndex: 1,
  ),
];