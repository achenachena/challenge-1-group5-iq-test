import 'package:flutter/material.dart';

void main() {
  runApp(const QuizMasterApp());
}

class QuizMasterApp extends StatelessWidget {
  const QuizMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF3A5BFF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IQ Test Challenge',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF5F7FF),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: seed,
          linearTrackColor: Color(0xFFDDE5FF),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

enum Difficulty { easy, medium, hard }

extension DifficultyX on Difficulty {
  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get subtitle => switch (this) {
        Difficulty.easy => 'Warm-up logic and pattern questions',
        Difficulty.medium => 'Mixed reasoning with a little more pressure',
        Difficulty.hard => 'Longer pattern jumps and denser verbal logic',
      };

  int get questionCount => switch (this) {
        Difficulty.easy => 6,
        Difficulty.medium => 8,
        Difficulty.hard => 10,
      };

  Color get color => switch (this) {
        Difficulty.easy => const Color(0xFF2AA876),
        Difficulty.medium => const Color(0xFFF59E0B),
        Difficulty.hard => const Color(0xFFEF4444),
      };
}

class Question {
  const Question({
    required this.id,
    required this.category,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.difficulty,
  });

  final String id;
  final String category;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final Difficulty difficulty;
}

class AnswerRecord {
  const AnswerRecord({
    required this.question,
    required this.selectedIndex,
  });

  final Question question;
  final int selectedIndex;

  bool get isCorrect => selectedIndex == question.correctIndex;
}

class QuizResult {
  const QuizResult({
    required this.difficulty,
    required this.answers,
  });

  final Difficulty difficulty;
  final List<AnswerRecord> answers;

  int get correctCount => answers.where((answer) => answer.isCorrect).length;
  int get total => answers.length;
  double get ratio => total == 0 ? 0 : correctCount / total;
  int get percentage => (ratio * 100).round();

  String get feedback {
    if (percentage >= 90) return 'Excellent reasoning. This is presentation-ready.';
    if (percentage >= 75) return 'Strong result. Your group can build on this nicely.';
    if (percentage >= 55) return 'Good start. A little more review will improve the score.';
    return 'Keep practicing. Review the explanations and try again.';
  }
}

final List<Question> _questionBank = <Question>[
  const Question(
    id: 'pattern-1',
    category: 'Pattern',
    difficulty: Difficulty.easy,
    prompt: 'What number should come next in the sequence: 2, 4, 8, 16, ?',
    options: ['18', '24', '30', '32'],
    correctIndex: 3,
    explanation: 'Each term is doubled, so 16 becomes 32.',
  ),
  const Question(
    id: 'math-1',
    category: 'Math',
    difficulty: Difficulty.easy,
    prompt: 'If a shirt costs 25 dollars and is discounted by 20%, what is the sale price?',
    options: ['20', '21', '22', '23'],
    correctIndex: 0,
    explanation: '20% of 25 is 5, so the discounted price is 20.',
  ),
  const Question(
    id: 'verbal-1',
    category: 'Verbal',
    difficulty: Difficulty.easy,
    prompt: 'BOOK is to READ as FORK is to ?',
    options: ['CUT', 'EAT', 'DRAW', 'WRITE'],
    correctIndex: 1,
    explanation: 'A book is used to read, and a fork is commonly used to eat.',
  ),
  const Question(
    id: 'logic-1',
    category: 'Logic',
    difficulty: Difficulty.easy,
    prompt: 'All roses are flowers. Some flowers fade quickly. Which statement must be true?',
    options: [
      'All flowers are roses',
      'Some roses fade quickly',
      'Roses are flowers',
      'No roses fade quickly',
    ],
    correctIndex: 2,
    explanation: 'The first sentence directly guarantees that roses are flowers.',
  ),
  const Question(
    id: 'pattern-2',
    category: 'Pattern',
    difficulty: Difficulty.medium,
    prompt: 'Find the missing number: 3, 6, 11, 18, 27, ?',
    options: ['36', '38', '41', '42'],
    correctIndex: 1,
    explanation: 'The gaps are +3, +5, +7, +9, so the next gap is +11. 27 + 11 = 38.',
  ),
  const Question(
    id: 'spatial-1',
    category: 'Spatial',
    difficulty: Difficulty.medium,
    prompt: 'A cube has 6 faces. If two opposite faces are painted red, how many faces are not red?',
    options: ['2', '3', '4', '5'],
    correctIndex: 2,
    explanation: 'Two painted faces means 6 - 2 = 4 faces are not red.',
  ),
  const Question(
    id: 'verbal-2',
    category: 'Verbal',
    difficulty: Difficulty.medium,
    prompt: 'Choose the odd one out.',
    options: ['Triangle', 'Square', 'Circle', 'Rectangle'],
    correctIndex: 2,
    explanation: 'Circle is the only option without straight sides or angles.',
  ),
  const Question(
    id: 'logic-2',
    category: 'Logic',
    difficulty: Difficulty.medium,
    prompt: 'If all coders are problem solvers and Mina is a coder, what follows?',
    options: [
      'Mina is not a problem solver',
      'Mina is a problem solver',
      'All problem solvers are coders',
      'No conclusion can be made',
    ],
    correctIndex: 1,
    explanation: 'The statement forms a direct chain: coder -> problem solver.',
  ),
  const Question(
    id: 'math-2',
    category: 'Math',
    difficulty: Difficulty.medium,
    prompt: 'A class has 18 students. One third are absent. How many are present?',
    options: ['6', '9', '12', '15'],
    correctIndex: 2,
    explanation: 'One third of 18 is 6 absent, so 12 are present.',
  ),
  const Question(
    id: 'pattern-3',
    category: 'Pattern',
    difficulty: Difficulty.hard,
    prompt: 'Which number completes the sequence: 1, 2, 6, 24, 120, ?',
    options: ['360', '600', '720', '840'],
    correctIndex: 2,
    explanation: 'This is the factorial pattern: 1!, 2!, 3!, 4!, 5!, so next is 6! = 720.',
  ),
  const Question(
    id: 'logic-3',
    category: 'Logic',
    difficulty: Difficulty.hard,
    prompt: 'Five friends sit in a row. Ana is left of Ben. Chen is right of Ben. Ben is left of Dana. Which person must be in the middle among these four?',
    options: ['Ana', 'Ben', 'Chen', 'Dana'],
    correctIndex: 1,
    explanation: 'Ana < Ben < Chen and Ben < Dana. Ben is the only person forced between left and right relations.',
  ),
  const Question(
    id: 'verbal-3',
    category: 'Verbal',
    difficulty: Difficulty.hard,
    prompt: 'CALM is to PANIC as ORDER is to ?',
    options: ['SORT', 'CHAOS', 'LIST', 'RULE'],
    correctIndex: 1,
    explanation: 'The relationship is opposites: calm vs panic, order vs chaos.',
  ),
  const Question(
    id: 'math-3',
    category: 'Math',
    difficulty: Difficulty.hard,
    prompt: 'A code multiplies a number by 3 and then subtracts 4. If the result is 23, what was the original number?',
    options: ['7', '8', '9', '10'],
    correctIndex: 2,
    explanation: '3x - 4 = 23, so 3x = 27 and x = 9.',
  ),
  const Question(
    id: 'spatial-2',
    category: 'Spatial',
    difficulty: Difficulty.hard,
    prompt: 'If you rotate the letter N by 180 degrees, what does it look like?',
    options: ['N', 'Z', 'M', 'A different symbol'],
    correctIndex: 0,
    explanation: 'A capital N remains N after a 180-degree rotation in block form.',
  ),
];

List<Question> buildQuiz(Difficulty difficulty) {
  final pool = _questionBank
      .where(
        (question) => question.difficulty.index <= difficulty.index,
      )
      .toList();
  pool.sort((a, b) => a.id.compareTo(b.id));
  return pool.take(difficulty.questionCount).toList(growable: false);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Difficulty selectedDifficulty = Difficulty.medium;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final contentWidth = constraints.maxWidth > 860 ? 860.0 : constraints.maxWidth;
            return Align(
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroPanel(difficulty: selectedDifficulty),
                      const SizedBox(height: 20),
                      Text(
                        'Pick a difficulty',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: Difficulty.values
                            .map(
                              (difficulty) => _DifficultyCard(
                                difficulty: difficulty,
                                selected: difficulty == selectedDifficulty,
                                onTap: () {
                                  setState(() {
                                    selectedDifficulty = difficulty;
                                  });
                                },
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: const [
                          _FeatureTile(
                            icon: Icons.psychology_alt_rounded,
                            title: 'Reasoning',
                            subtitle: 'Pattern, logic, verbal, and math questions.',
                          ),
                          _FeatureTile(
                            icon: Icons.dashboard_customize_rounded,
                            title: 'Multiple screens',
                            subtitle: 'Welcome, quiz, results, and answer review flow.',
                          ),
                          _FeatureTile(
                            icon: Icons.devices_rounded,
                            title: 'Responsive UI',
                            subtitle: 'Works on phone, tablet, and Flutter web sizes.',
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => QuizScreen(
                                difficulty: selectedDifficulty,
                                questions: buildQuiz(selectedDifficulty),
                              ),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 18,
                          ),
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text('Start ${selectedDifficulty.label} Quiz'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.difficulty,
    required this.questions,
  });

  final Difficulty difficulty;
  final List<Question> questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int? selectedIndex;
  final List<AnswerRecord> answers = <AnswerRecord>[];

  Question get currentQuestion => widget.questions[currentIndex];

  void submitAnswer(int index) {
    if (selectedIndex != null) return;
    setState(() {
      selectedIndex = index;
      answers.add(
        AnswerRecord(question: currentQuestion, selectedIndex: index),
      );
    });
  }

  void nextQuestion() {
    if (selectedIndex == null) return;
    if (currentIndex == widget.questions.length - 1) {
      final result = QuizResult(
        difficulty: widget.difficulty,
        answers: answers,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(result: result),
        ),
      );
      return;
    }

    setState(() {
      currentIndex += 1;
      selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = (currentIndex + 1) / widget.questions.length;
    final hasAnswered = selectedIndex != null;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Challenge 1 – IQ Test'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth > 920 ? 920.0 : constraints.maxWidth;
            return Align(
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _Pill(
                            label: widget.difficulty.label,
                            color: widget.difficulty.color,
                          ),
                          const SizedBox(width: 10),
                          _Pill(
                            label: currentQuestion.category,
                            color: theme.colorScheme.primary,
                          ),
                          const Spacer(),
                          Text(
                            'Question ${currentIndex + 1}/${widget.questions.length}',
                            style: theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(value: progress),
                      const SizedBox(height: 20),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                currentQuestion.prompt,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 18),
                              ...List<Widget>.generate(
                                currentQuestion.options.length,
                                (index) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _OptionTile(
                                    text: currentQuestion.options[index],
                                    state: _optionState(index),
                                    onTap: () => submitAnswer(index),
                                  ),
                                ),
                              ),
                              if (hasAnswered) ...[
                                const SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: _selectedCorrectly
                                          ? const Color(0xFFBBF7D0)
                                          : const Color(0xFFFECACA),
                                    ),
                                  ),
                                  child: Text(
                                    currentQuestion.explanation,
                                    style: theme.textTheme.bodyLarge,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: currentIndex == 0
                                  ? () => Navigator.of(context).pop()
                                  : () {
                                      setState(() {
                                        answers.removeLast();
                                        currentIndex -= 1;
                                        selectedIndex = answers.lastOrNull?.selectedIndex;
                                      });
                                    },
                              child: Text(currentIndex == 0 ? 'Exit quiz' : 'Back'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: hasAnswered ? nextQuestion : null,
                              child: Text(
                                currentIndex == widget.questions.length - 1
                                    ? 'Finish quiz'
                                    : 'Next question',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  bool get _selectedCorrectly =>
      selectedIndex != null && selectedIndex == currentQuestion.correctIndex;

  OptionVisualState _optionState(int index) {
    if (selectedIndex == null) return OptionVisualState.idle;
    if (index == currentQuestion.correctIndex) return OptionVisualState.correct;
    if (index == selectedIndex) return OptionVisualState.wrong;
    return OptionVisualState.disabled;
  }
}

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});

  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz result')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 48,
                            backgroundColor: result.difficulty.color.withValues(alpha: 0.12),
                            child: Text(
                              '${result.percentage}%',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: result.difficulty.color,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            '${result.correctCount} out of ${result.total} correct',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            result.feedback,
                            style: theme.textTheme.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 18),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.center,
                            children: [
                              _ScoreTile(
                                title: 'Difficulty',
                                value: result.difficulty.label,
                              ),
                              _ScoreTile(
                                title: 'Category mix',
                                value: 'Logic / Math / Verbal / Pattern',
                              ),
                              _ScoreTile(
                                title: 'Ready to demo',
                                value: result.percentage >= 75 ? 'Yes' : 'Needs another pass',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(
                              builder: (_) => QuizScreen(
                                difficulty: result.difficulty,
                                questions: buildQuiz(result.difficulty),
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Try again'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ReviewScreen(result: result),
                            ),
                          );
                        },
                        icon: const Icon(Icons.fact_check_outlined),
                        label: const Text('Review answers'),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute<void>(
                              builder: (_) => const HomeScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        icon: const Icon(Icons.home_outlined),
                        label: const Text('Back to home'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key, required this.result});

  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Answer review')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth > 900 ? 900.0 : constraints.maxWidth;
            return Align(
              alignment: Alignment.topCenter,
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: result.answers.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final answer = result.answers[index];
                  return ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  answer.isCorrect
                                      ? Icons.check_circle_rounded
                                      : Icons.cancel_rounded,
                                  color: answer.isCorrect
                                      ? const Color(0xFF16A34A)
                                      : const Color(0xFFDC2626),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Q${index + 1}. ${answer.question.prompt}',
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text('Your answer: ${answer.question.options[answer.selectedIndex]}'),
                            Text(
                              'Correct answer: ${answer.question.options[answer.question.correctIndex]}',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 8),
                            Text(answer.question.explanation),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.difficulty});

  final Difficulty difficulty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF3A5BFF), Color(0xFF60A5FA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'Group 5 • IQ Test App',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Challenge 1: Flutter IQ Test',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'A multi-screen quiz app with custom styling, scoring, review mode, and responsive layout for Android, iOS, and web demos.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _StatCard(label: 'Selected mode', value: difficulty.label),
              _StatCard(label: 'Question count', value: '${difficulty.questionCount}'),
              const _StatCard(label: 'Screens', value: '4'),
            ],
          ),
        ],
      ),
    );
  }
}

class _DifficultyCard extends StatelessWidget {
  const _DifficultyCard({
    required this.difficulty,
    required this.selected,
    required this.onTap,
  });

  final Difficulty difficulty;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected ? difficulty.color.withValues(alpha: 0.12) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? difficulty.color : const Color(0xFFD8DDF7),
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bolt_rounded, color: difficulty.color),
                const Spacer(),
                if (selected)
                  Icon(Icons.check_circle_rounded, color: difficulty.color),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              difficulty.label,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(difficulty.subtitle),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(subtitle),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(fontWeight: FontWeight.w700, color: color),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 140),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

enum OptionVisualState { idle, correct, wrong, disabled }

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String text;
  final OptionVisualState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = switch (state) {
      OptionVisualState.idle =>
        (bg: Colors.white, border: const Color(0xFFD8DDF7), fg: Colors.black87),
      OptionVisualState.correct =>
        (bg: const Color(0xFFECFDF3), border: const Color(0xFF22C55E), fg: const Color(0xFF166534)),
      OptionVisualState.wrong =>
        (bg: const Color(0xFFFEF2F2), border: const Color(0xFFEF4444), fg: const Color(0xFF991B1B)),
      OptionVisualState.disabled =>
        (bg: const Color(0xFFF8FAFC), border: const Color(0xFFE2E8F0), fg: const Color(0xFF64748B)),
    };

    return InkWell(
      onTap: state == OptionVisualState.idle ? onTap : null,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: palette.bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: palette.border, width: 1.5),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: palette.fg,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class _ScoreTile extends StatelessWidget {
  const _ScoreTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD8DDF7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFF64748B))),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

extension<T> on List<T> {
  T? get lastOrNull => isEmpty ? null : last;
}
