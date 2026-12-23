import 'package:flutter/material.dart';

const Color primaryBlue = Color(0xFF1455B8);
const Color lightBlue = Color(0xFFEAF1FC);
const Color pageBackground = Color(0xFFF7F8FC);

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() =>
      _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  int currentIndex = 0;
  bool showAnswer = false;

  final List<Map<String, dynamic>> cards = [
    {
      'question': 'What is spaced repetition?',
      'answer':
          'A learning technique that reviews information at increasing intervals.',
      'known': false,
    },
    {
      'question': 'What is Software Engineering?',
      'answer': 'The systematic approach to software development.',
      'known': true,
    },
    {
      'question': 'What is SDLC?',
      'answer': 'Software Development Life Cycle.',
      'known': true,
    },
    {
      'question': 'What is Flutter?',
      'answer': 'A UI framework developed by Google.',
      'known': true,
    },
    {
      'question': 'What is Dart?',
      'answer': 'A programming language developed by Google.',
      'known': true,
    },
    {
      'question': 'What is Artificial Intelligence?',
      'answer': 'The simulation of human intelligence by machines.',
      'known': true,
    },
    {
      'question': 'What is a database?',
      'answer': 'An organized collection of information.',
      'known': true,
    },
    {
      'question': 'What is an algorithm?',
      'answer': 'A sequence of steps to solve a problem.',
      'known': true,
    },
    {
      'question': 'What is UI?',
      'answer': 'User Interface.',
      'known': true,
    },
    {
      'question': 'What is UX?',
      'answer': 'User Experience.',
      'known': true,
    },
    {
      'question': 'What is debugging?',
      'answer': 'Finding and fixing errors in code.',
      'known': true,
    },
    {
      'question': 'What is a widget in Flutter?',
      'answer': 'A basic building block of a Flutter interface.',
      'known': true,
    },
    {
      'question': 'What is a variable?',
      'answer': 'A named storage location for a value.',
      'known': true,
    },
    {
      'question': 'What is OOP?',
      'answer': 'Object-Oriented Programming.',
      'known': true,
    },
    {
      'question': 'What is a function?',
      'answer': 'A reusable block of code.',
      'known': false,
    },
    {
      'question': 'What is an operating system?',
      'answer': 'Software that manages computer hardware and programs.',
      'known': false,
    },
    {
      'question': 'What is cloud computing?',
      'answer': 'Using computing services over the internet.',
      'known': false,
    },
    {
      'question': 'What is machine learning?',
      'answer': 'A field of AI that learns from data.',
      'known': false,
    },
    {
      'question': 'What is a class in Dart?',
      'answer': 'A blueprint for creating objects.',
      'known': false,
    },
    {
      'question': 'What is an application?',
      'answer': 'A program designed to perform specific tasks.',
      'known': false,
    },
  ];

  int get totalCards => cards.length;

  int get learnedCards =>
      cards.where((card) => card['known'] == true).length;

  double get progress =>
      totalCards == 0 ? 0 : learnedCards / totalCards;

  void flipCard() {
    setState(() {
      showAnswer = !showAnswer;
    });
  }

  void rateCard(bool known) {
    setState(() {
      cards[currentIndex]['known'] = known;
    });
  }

  void nextCard() {
    setState(() {
      currentIndex = (currentIndex + 1) % cards.length;
      showAnswer = false;
    });
  }

  void previousCard() {
    setState(() {
      currentIndex =
          (currentIndex - 1 + cards.length) % cards.length;
      showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = cards[currentIndex];

    return Scaffold(
      backgroundColor: pageBackground,

      appBar: AppBar(
        backgroundColor: pageBackground,
        elevation: 0,
        automaticallyImplyLeading: false,

        title: const Text(
          'Flashcards',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Learning Progress'),
                  content: Text(
                    'Total Cards: $totalCards\n'
                    'Learned Cards: $learnedCards\n'
                    'Progress: ${(progress * 100).round()}%',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(
              Icons.bar_chart,
              color: primaryBlue,
              size: 30,
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 15),

          child: Column(
            children: [

              // Statistics container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 5,
                ),

                decoration: BoxDecoration(
                  color: primaryBlue,
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [

                    statItem(
                      Icons.style,
                      '$totalCards',
                      'Total',
                    ),

                    statItem(
                      Icons.check_circle,
                      '$learnedCards',
                      'Learned',
                    ),

                    statItem(
                      Icons.donut_large,
                      '${(progress * 100).round()}%',
                      'Progress',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Card number
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${currentIndex + 1}/$totalCards',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Main flashcard
              Expanded(
                child: GestureDetector(
                  onTap: flipCard,

                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),

                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: child,
                      );
                    },

                    child: Container(
                      key: ValueKey(
                        '${currentIndex}_$showAnswer',
                      ),

                      width: double.infinity,
                      padding: const EdgeInsets.all(22),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: const Color(0xFFE9EDF5),
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          const Icon(
                            Icons.lightbulb,
                            color: Color(0xFFFFB300),
                            size: 55,
                          ),

                          const SizedBox(height: 25),

                          Text(
                            showAnswer ? 'Answer' : card['question'],
                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),

                          const SizedBox(height: 35),

                          if (showAnswer)
                            Text(
                              card['answer'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 21,
                                color: Color(0xFF315C91),
                                height: 1.5,
                              ),
                            )
                          else
                            const SizedBox.shrink(),

                          const SizedBox(height: 20),

                          Text(
                            showAnswer
                                ? 'Tap to see question'
                                : 'Tap to reveal answer',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Rating and answer buttons
              Row(
                children: [

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => rateCard(false),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFE4DF),
                        foregroundColor: Colors.deepOrange,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 19,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      child: const Icon(
                        Icons.thumb_down,
                        size: 27,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    flex: 2,

                    child: ElevatedButton(
                      onPressed: flipCard,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 19,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),

                      child: Text(
                        showAnswer ? 'Show Question' : 'Show Answer',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => rateCard(true),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDDF4E5),
                        foregroundColor: Colors.green,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 19,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      child: const Icon(
                        Icons.thumb_up,
                        size: 27,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Next Card button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: nextCard,

                  icon: const Icon(
                    Icons.refresh,
                    size: 25,
                  ),

                  label: const Text(
                    'Next Card',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: lightBlue,
                    foregroundColor: primaryBlue,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      vertical: 17,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Statistics item
  Widget statItem(
    IconData icon,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 30,
        ),

        const SizedBox(height: 7),

        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}