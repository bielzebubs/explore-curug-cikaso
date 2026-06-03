class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class QuizResult {
  final int score;
  final int total;
  final List<bool> answers;

  const QuizResult({
    required this.score,
    required this.total,
    required this.answers,
  });

  double get percentage => score / total;

  String get grade {
    if (percentage == 1.0) return 'Sempurna!';
    if (percentage >= 0.8) return 'Sangat Bagus!';
    if (percentage >= 0.6) return 'Bagus!';
    if (percentage >= 0.4) return 'Terus Belajar!';
    return 'Coba Lagi!';
  }

  String get message {
    if (percentage == 1.0) return 'Luar biasa! Kamu sangat mengenal Curug Cikaso.';
    if (percentage >= 0.8) return 'Pengetahuanmu tentang Curug Cikaso sudah sangat baik!';
    if (percentage >= 0.6) return 'Cukup bagus! Baca lagi informasi untuk hasil lebih baik.';
    if (percentage >= 0.4) return 'Jangan menyerah! Pelajari lagi informasinya.';
    return 'Yuk baca halaman Informasi dulu sebelum mencoba lagi!';
  }
}
