import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';
import '../data/auth_service.dart';
import '../models/quiz_model.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  bool _answered = false;
  int _score = 0;
  int _pointsEarned = 0;
  List<bool> _answerHistory = [];
  bool _showResult = false;

  QuizQuestion get _currentQuestion => AppData.quizQuestions[_currentIndex];
  int get _total => AppData.quizQuestions.length;

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _currentQuestion.correctIndex) {
        _score++;
        _answerHistory.add(true);
      } else {
        _answerHistory.add(false);
      }
    });
  }

  Future<void> _nextQuestion() async {
    if (_currentIndex < _total - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      await _completeQuiz();
      if (!mounted) return;
      setState(() => _showResult = true);
    }
  }

  Future<void> _completeQuiz() async {
    final pointsEarned = (_score * 15) + 50;
    _pointsEarned = pointsEarned;
    await AuthService.addQuizPoints(pointsEarned);
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _answered = false;
      _score = 0;
      _pointsEarned = 0;
      _answerHistory = [];
      _showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _showResult ? _buildResult() : _buildQuiz(),
    );
  }

  Widget _buildQuiz() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: AppColors.primary,
          leading: const BackButton(color: Colors.white),
          automaticallyImplyLeading: true,
          expandedHeight: 160,
          flexibleSpace: FlexibleSpaceBar(
            collapseMode: CollapseMode.parallax,
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                ),
              ),
              padding: const EdgeInsets.fromLTRB(16, 44, 16, 12),
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'Kuis Interaktif',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: (_currentIndex + 1) / _total,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 64),
                              valueColor: const AlwaysStoppedAnimation(
                                  AppColors.accent),
                              minHeight: 5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '${_currentIndex + 1} / $_total',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Score badge
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.primarySurface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.stars_rounded,
                              color: AppColors.primary, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'Skor: $_score',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Question card
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border, width: 0.5),
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pertanyaan ${_currentIndex + 1}',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _currentQuestion.question,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // Options
                ..._currentQuestion.options.asMap().entries.map((entry) {
                  final i = entry.key;
                  final option = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _OptionTile(
                      label: String.fromCharCode(65 + i), // A, B, C, D
                      text: option,
                      state: _getOptionState(i),
                      onTap: () => _selectOption(i),
                    ),
                  );
                }),

                // Explanation
                if (_answered)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(top: 4, bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _selectedOption == _currentQuestion.correctIndex
                          ? AppColors.primarySurface
                          : const Color(0xFFFEEEEE),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _selectedOption == _currentQuestion.correctIndex
                            ? AppColors.primary.withValues(alpha: 76)
                            : AppColors.error.withValues(alpha: 76),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          _selectedOption == _currentQuestion.correctIndex
                              ? Icons.lightbulb_rounded
                              : Icons.info_outline_rounded,
                          size: 16,
                          color:
                              _selectedOption == _currentQuestion.correctIndex
                                  ? AppColors.primary
                                  : AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _currentQuestion.explanation,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              color: _selectedOption ==
                                      _currentQuestion.correctIndex
                                  ? AppColors.primary
                                  : AppColors.error,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Action buttons
                Row(
                  children: [
                    if (!_answered)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _nextQuestion,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            'Lewati',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    if (_answered) ...[
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _nextQuestion,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 0,
                          ),
                          child: Text(
                            _currentIndex < _total - 1
                                ? 'Selanjutnya →'
                                : 'Lihat Hasil',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  OptionState _getOptionState(int index) {
    if (!_answered) return OptionState.idle;
    if (index == _currentQuestion.correctIndex) return OptionState.correct;
    if (index == _selectedOption) return OptionState.wrong;
    return OptionState.idle;
  }

  Widget _buildResult() {
    final result = QuizResult(
      score: _score,
      total: _total,
      answers: _answerHistory,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primary,
        title: const Text(
          'Hasil Kuis',
          style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Score circle
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primarySurface,
                      border: Border.all(color: AppColors.primary, width: 3),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$_score',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            height: 1,
                          ),
                        ),
                        Text(
                          'dari $_total',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    result.grade,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    result.message,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Poin kuis yang kamu peroleh: +$_pointsEarned',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      color: AppColors.accent,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Answer breakdown
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan Jawaban',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _answerHistory.asMap().entries.map((entry) {
                      final correct = entry.value;
                      return Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: correct
                              ? AppColors.primarySurface
                              : AppColors.errorSurface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: correct
                                ? AppColors.primary.withValues(alpha: 76)
                                : AppColors.error.withValues(alpha: 76),
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            correct ? Icons.check_rounded : Icons.close_rounded,
                            size: 18,
                            color:
                                correct ? AppColors.primary : AppColors.error,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _StatChip(
                        label: 'Benar',
                        value: '$_score',
                        color: AppColors.primary,
                        bgColor: AppColors.primarySurface,
                      ),
                      const SizedBox(width: 8),
                      _StatChip(
                        label: 'Salah',
                        value: '${_total - _score}',
                        color: AppColors.error,
                        bgColor: AppColors.errorSurface,
                      ),
                      const SizedBox(width: 8),
                      _StatChip(
                        label: 'Nilai',
                        value:
                            '${(result.percentage * 100).toStringAsFixed(0)}%',
                        color: AppColors.secondary,
                        bgColor: AppColors.secondarySurface,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Retry button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _resetQuiz,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text(
                  'Ulangi Kuis',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 15),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

enum OptionState { idle, correct, wrong }

class _OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final OptionState state;
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.text,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    Color bgColor;
    Color labelBg;
    Color labelFg;
    Color textColor;

    switch (state) {
      case OptionState.correct:
        borderColor = AppColors.primary;
        bgColor = AppColors.primarySurface;
        labelBg = AppColors.primary;
        labelFg = Colors.white;
        textColor = AppColors.primary;
        break;
      case OptionState.wrong:
        borderColor = AppColors.error;
        bgColor = AppColors.errorSurface;
        labelBg = AppColors.error;
        labelFg = Colors.white;
        textColor = AppColors.error;
        break;
      case OptionState.idle:
        borderColor = AppColors.border;
        bgColor = AppColors.surface;
        labelBg = AppColors.surfaceVariant;
        labelFg = AppColors.textSecondary;
        textColor = AppColors.textPrimary;
        break;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: borderColor, width: state == OptionState.idle ? 0.5 : 1),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: labelBg,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: labelFg,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  color: textColor,
                  fontWeight: state == OptionState.idle
                      ? FontWeight.w400
                      : FontWeight.w500,
                ),
              ),
            ),
            if (state == OptionState.correct)
              const Icon(Icons.check_circle_rounded,
                  color: AppColors.primary, size: 18),
            if (state == OptionState.wrong)
              const Icon(Icons.cancel_rounded,
                  color: AppColors.error, size: 18),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color bgColor;

  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 64)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                color: color.withValues(alpha: 178),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
