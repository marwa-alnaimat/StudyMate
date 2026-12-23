import 'dart:async';
import 'package:flutter/material.dart';

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen> {
  final Color purple = const Color(0xFF5636C5);
  final Color darkPurple = const Color(0xFF30205F);

  Timer? timer;

  // Scroll Controller
  final ScrollController _scrollController = ScrollController();

  int selectedMode = 0;
  int remainingSeconds = 1500;
  int completedSessions = 0;
  bool isRunning = false;

  final List<int> durations = [1500, 300, 900];
  final List<String> modeNames = [
    'Focus Time',
    'Short Break',
    'Long Break'
  ];
  final List<String> emojis = ['🍅', '☕', '🌿'];

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void changeMode(int index) {
    timer?.cancel();

    setState(() {
      selectedMode = index;
      remainingSeconds = durations[index];
      isRunning = false;
    });
  }

  void startTimer() {
    if (isRunning) {
      timer?.cancel();
      setState(() {
        isRunning = false;
      });
      return;
    }

    setState(() {
      isRunning = true;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer?.cancel();

        setState(() {
          isRunning = false;

          if (selectedMode == 0) {
            completedSessions++;

            if (completedSessions % 4 == 0) {
              selectedMode = 2;
            } else {
              selectedMode = 1;
            }
          } else {
            selectedMode = 0;
          }

          remainingSeconds = durations[selectedMode];
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Session completed!'),
          ),
        );
      }
    });
  }

  void resetTimer() {
    timer?.cancel();

    setState(() {
      isRunning = false;
      remainingSeconds = durations[selectedMode];
    });
  }

  void showSettings() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Timer Settings'),
          content: const Text(
            'Focus Time: 25 minutes\n'
            'Short Break: 5 minutes\n'
            'Long Break: 15 minutes',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        interactive: true,
        child: SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.vertical,
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Pomodoro Timer',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: darkPurple,
                      ),
                    ),
                    IconButton(
                      onPressed: showSettings,
                      icon: Icon(
                        Icons.settings_outlined,
                        color: purple,
                        size: 27,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Timer Circle
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: purple.withOpacity(0.08),
                  border: Border.all(
                    color: purple.withOpacity(0.25),
                    width: 8,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      emojis[selectedMode],
                      style: const TextStyle(fontSize: 35),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      formattedTime,
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: darkPurple,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      modeNames[selectedMode],
                      style: TextStyle(
                        fontSize: 17,
                        color: purple,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Play / Pause Button
                    ElevatedButton(
                      onPressed: startTimer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: purple,
                        foregroundColor: Colors.white,
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(15),
                      ),
                      child: Icon(
                        isRunning ? Icons.pause : Icons.play_arrow,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Reset Button
              TextButton.icon(
                onPressed: resetTimer,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Timer'),
                style: TextButton.styleFrom(
                  foregroundColor: purple,
                ),
              ),

              const SizedBox(height: 20),

              // Mode Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: buildModeButton(0, 'Focus'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: buildModeButton(1, 'Short Break'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: buildModeButton(2, 'Long Break'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Motivation Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: purple.withOpacity(0.09),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Text(
                      '💪',
                      style: TextStyle(fontSize: 30),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stay focused!',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: darkPurple,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'You can do it!',
                            style: TextStyle(
                              fontSize: 14,
                              color: darkPurple.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Today's Sessions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today's Sessions",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkPurple,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$completedSessions / 4',
                          style: TextStyle(
                            fontSize: 16,
                            color: purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Completed',
                          style: TextStyle(
                            color: darkPurple.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: (completedSessions / 4).clamp(0.0, 1.0),
                      backgroundColor: purple.withOpacity(0.12),
                      valueColor: AlwaysStoppedAnimation<Color>(purple),
                      minHeight: 9,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildModeButton(int index, String title) {
    final bool isSelected = selectedMode == index;

    return ElevatedButton(
      onPressed: () => changeMode(index),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? purple : Colors.white,
        foregroundColor: isSelected ? Colors.white : darkPurple,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 5,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: purple.withOpacity(0.3),
          ),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}



