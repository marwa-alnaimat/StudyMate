
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_theme.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  final List<Map<String, String>> flashcards = [
    {
      'question': 'What is spaced repetition?',
      'answer':
          'A learning technique that reviews information at increasing intervals to improve long-term memory.',
    },
    {
      'question': 'What is an algorithm?',
      'answer':
          'A step-by-step set of instructions designed to solve a specific problem.',
    },
    {
      'question': 'What is object-oriented programming?',
      'answer':
          'A programming paradigm based on objects that contain data and methods.',
    },
    {
      'question': 'What is a database?',
      'answer':
          'An organized collection of data that can be stored, accessed, and managed.',
    },
    {
      'question': 'What is an API?',
      'answer':
          'A set of rules that allows different software applications to communicate.',
    },
  ];

  int currentIndex = 0;
int learnedCount = 0;
bool isAnswerVisible = false;
final Set<int> learnedCards = {};

@override
void initState() {
  super.initState();
  loadProgress();
}

Future<void> loadProgress() async {
  final prefs = await SharedPreferences.getInstance();

  final savedCards = prefs.getStringList('learnedFlashcards') ?? [];

  setState(() {
    learnedCards.addAll(
      savedCards.map((card) => int.parse(card)),
    );
    learnedCount = learnedCards.length;
  });
}

  void flipCard() {
    setState(() {
      isAnswerVisible = !isAnswerVisible;
    });
  }

  Future<void> markCard(bool learned) async {
  setState(() {
    if (learned) {
      learnedCards.add(currentIndex);
    } else {
      learnedCards.remove(currentIndex);
    }

    learnedCount = learnedCards.length;
    isAnswerVisible = false;

    if (currentIndex < flashcards.length - 1) {
      currentIndex++;
    } else {
      currentIndex = 0;
    }
  });

  final prefs = await SharedPreferences.getInstance();

  await prefs.setStringList(
    'learnedFlashcards',
    learnedCards.map((card) => card.toString()).toList(),
  );
}

  void nextCard() {
    setState(() {
      currentIndex = (currentIndex + 1) % flashcards.length;
      isAnswerVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = learnedCount / flashcards.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 22),

              // Header
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: AppColors.lavender,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 13),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flashcards',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Learn something new today',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Statistics
              Container(
                padding: const EdgeInsets.all(19),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildStat(
                          'TOTAL',
                          '${flashcards.length}',
                          Icons.layers_rounded,
                        ),
                        _buildStat(
                          'LEARNED',
                          '$learnedCount',
                          Icons.check_circle_outline_rounded,
                        ),
                        _buildStat(
                          'PROGRESS',
                          '${(progress * 100).round()}%',
                          Icons.trending_up_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.mint,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Card counter
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Your study deck',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lavender,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${currentIndex + 1} / ${flashcards.length}',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 17),

              // Flashcard
             SizedBox(
                    height: 320,
                    child: GestureDetector(
                      onTap: flipCard,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: animation,
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      key: ValueKey(
                        '$currentIndex-$isAnswerVisible',
                      ),
                      width: double.infinity,
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(
                          color: AppColors.lavender,
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.07),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: isAnswerVisible
                                  ? const Color(0xFFE3F8F1)
                                  : AppColors.lavender,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isAnswerVisible ? 'ANSWER' : 'QUESTION',
                              style: TextStyle(
                                color: isAnswerVisible
                                    ? const Color(0xFF27866B)
                                    : AppColors.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          Icon(
                            isAnswerVisible
                                ? Icons.lightbulb_outline_rounded
                                : Icons.psychology_alt_rounded,
                            size: 42,
                            color: AppColors.primary,
                          ),

                          const SizedBox(height: 25),

                          Text(
                            isAnswerVisible
                                ? flashcards[currentIndex]['answer']!
                                : flashcards[currentIndex]['question']!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isAnswerVisible ? 18 : 23,
                              height: 1.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          const SizedBox(height: 30),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.touch_app_rounded,
                                size: 16,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 7),
                              Text(
                                isAnswerVisible
                                    ? 'Tap to see question'
                                    : 'Tap to reveal answer',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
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

              const SizedBox(height: 20),

              // Feedback buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => markCard(false),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Still learning'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(
                          color: AppColors.primary,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => markCard(true),
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('Got it!'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Next card
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: nextCard,
                  child: const Text(
                    'Skip for now  →',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String title, String value, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.mint,
            size: 21,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white70,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}
