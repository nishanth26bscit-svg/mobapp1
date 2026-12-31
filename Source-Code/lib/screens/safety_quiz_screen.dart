import 'package:material_ui/material_ui.dart';

import '../services/safety_quiz_service.dart';

class SafetyQuizScreen extends StatefulWidget {
  const SafetyQuizScreen({super.key});

  @override
  State<SafetyQuizScreen> createState() => _SafetyQuizScreenState();
}

class _SafetyQuizScreenState extends State<SafetyQuizScreen> {
  int _questionCount = 5;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;

  List<QuizQuestion> get _activeQuestions =>
      SafetyQuizService.allQuestions.take(_questionCount).toList();

  void _startQuiz(int count) {
    setState(() {
      _questionCount = count;
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final current = _activeQuestions[_currentIndex];
    setState(() {
      _selectedOption = index;
      if (index == current.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      _currentIndex++;
      _selectedOption = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final questions = _activeQuestions;
    final isFinished = _currentIndex >= questions.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Safety Quiz',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Interactive 15-question or quick 5-question quiz with instant explanations',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 14),

          // Mode selector
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Quick 5 Questions'),
                selected: _questionCount == 5,
                onSelected: (_) => _startQuiz(5),
              ),
              ChoiceChip(
                label: const Text('Full 15 Questions'),
                selected: _questionCount == 15,
                onSelected: (_) => _startQuiz(15),
              ),
            ],
          ),
          const SizedBox(height: 18),

          if (isFinished)
            Card(
              elevation: 0,
              color: colors.primaryContainer.withValues(alpha: 0.45),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.emoji_events_outlined, size: 48, color: colors.primary),
                    const SizedBox(height: 10),
                    Text(
                      'Quiz Complete!',
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Score: $_score / ${questions.length}',
                      style: textTheme.headlineSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => _startQuiz(_questionCount),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retake Quiz'),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${_currentIndex + 1} of ${questions.length}',
                  style: textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Score: $_score',
                  style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: (_currentIndex + 1) / questions.length,
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              questions[_currentIndex].question,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            ...questions[_currentIndex].options.asMap().entries.map((entry) {
              final idx = entry.key;
              final option = entry.value;
              final answered = _selectedOption != null;
              final isCorrect = idx == questions[_currentIndex].correctIndex;
              final isSelected = idx == _selectedOption;

              Color? borderColor;
              if (answered) {
                if (isCorrect) {
                  borderColor = colors.primary;
                } else if (isSelected) {
                  borderColor = colors.error;
                }
              }

              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: borderColor ?? colors.outlineVariant,
                    width: borderColor != null ? 2 : 1,
                  ),
                ),
                child: ListTile(
                  title: Text(option, style: const TextStyle(fontWeight: FontWeight.w600)),
                  trailing: answered && isCorrect
                      ? Icon(Icons.check_circle, color: colors.primary)
                      : (answered && isSelected && !isCorrect
                          ? Icon(Icons.cancel, color: colors.error)
                          : null),
                  onTap: () => _selectOption(idx),
                ),
              );
            }),
            if (_selectedOption != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedOption == questions[_currentIndex].correctIndex
                          ? 'Correct!'
                          : 'Not quite',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: _selectedOption == questions[_currentIndex].correctIndex
                            ? colors.primary
                            : colors.error,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(questions[_currentIndex].explanation),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: _nextQuestion,
                child: Text(
                  _currentIndex + 1 < questions.length
                      ? 'Next Question'
                      : 'Finish Quiz',
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
