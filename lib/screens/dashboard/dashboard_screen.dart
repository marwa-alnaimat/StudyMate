
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/task_preview_card.dart';

class DashboardScreen extends StatefulWidget {
  final String? userName;

  const DashboardScreen({
    super.key,
    this.userName,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<PreviewTask> tasks = [
    PreviewTask(
      title: 'Review Data Structures',
      date: 'Today • 10:00 AM',
      isCompleted: true,
    ),
    PreviewTask(
      title: 'Finish Flutter Project',
      date: 'Tomorrow • 2:00 PM',
    ),
    PreviewTask(
      title: 'Study for Exam',
      date: 'Thu, Dec 24 • 6:00 PM',
    ),
  ];

  bool showNotifications = false;

  final List<String> notifications = [
    'Welcome to StudyMate!',
    'Your study dashboard is ready.',
  ];

  final Set<int> readNotifications = {};

  void toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  void markAllAsRead() {
    setState(() {
      readNotifications.addAll(
        List.generate(notifications.length, (index) => index),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedTasks =
        tasks.where((task) => task.isCompleted).length;

    final progress =
        tasks.isEmpty ? 0.0 : completedTasks / tasks.length;

    final percentage = (progress * 100).round();
    final upcomingTasks = tasks.asMap().entries
    .where((entry) => !entry.value.isCompleted)
    .toList();
    final unreadCount =
        notifications.length - readNotifications.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.lavender,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: AppColors.primary,
                          size: 27,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'StudyMate',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const Spacer(),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                showNotifications = !showNotifications;
                              });
                            },
                            icon: Icon(
                              showNotifications
                                  ? Icons.notifications_rounded
                                  : Icons.notifications_none_rounded,
                              color: AppColors.primaryDark,
                              size: 27,
                            ),
                          ),
                          if (unreadCount > 0)
                            Positioned(
                              right: 7,
                              top: 7,
                              child: Container(
                                width: 9,
                                height: 9,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Welcome section
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.userName == null
                                  ? 'Welcome back! 👋'
                                  : 'Hello, ${widget.userName}! 👋',
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            const SizedBox(height: 7),
                            const Text(
                              "Keep going! You're doing great!",
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const _BooksIllustration(),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Progress card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primary,
                          Color(0xFF8065D9),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Study Progress',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            SizedBox(
                              width: 92,
                              height: 92,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 88,
                                    height: 88,
                                    child: CircularProgressIndicator(
                                      value: progress,
                                      strokeWidth: 8,
                                      backgroundColor: Colors.white24,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                      strokeCap: StrokeCap.round,
                                    ),
                                  ),
                                  Text(
                                    '$percentage%',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 22),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'This Week',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    '$completedTasks / ${tasks.length} Tasks',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 21,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  const Text(
                                    'Keep up the good work!',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Upcoming tasks
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Upcoming Tasks',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Tasks page will be available soon',
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'See All →',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

           if (upcomingTasks.isEmpty)
  Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(
      vertical: 28,
      horizontal: 20,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      children: [
        Icon(
          Icons.event_available_rounded,
          size: 38,
          color: AppColors.primary,
        ),
        const SizedBox(height: 12),
        Text(
          tasks.isEmpty
              ? 'No tasks yet'
              : "You're all caught up!",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          tasks.isEmpty
              ? 'Add your first task to get started.'
              : 'You have completed all your tasks.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    ),
  )
else
  ...upcomingTasks.map((entry) {
    final index = entry.key;
    final task = entry.value;

    return TaskPreviewCard(
      title: task.title,
      date: task.date,
      isCompleted: false,
      onTap: () => toggleTask(index),
    );
  }),

                  const SizedBox(height: 16),

                  // Shortcuts
                  Row(
                    children: [
                      Expanded(
                        child: _ShortcutCard(
                          title: 'Flashcards',
                          subtitle: 'Study your sets',
                          icon: Icons.style_rounded,
                          backgroundColor: AppColors.lavender,
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Flashcards page will be available soon',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ShortcutCard(
                          title: 'Pomodoro',
                          subtitle: '25 min',
                          icon: Icons.timer_rounded,
                          backgroundColor: AppColors.mint,
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Pomodoro page will be available soon',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Notifications popup
            if (showNotifications)
              Positioned(
                top: 55,
                right: 16,
                child: Material(
                  elevation: 8,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 290,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Notifications',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                onPressed: () {
                                  setState(() {
                                    showNotifications = false;
                                  });
                                },
                                icon: const Icon(Icons.close, size: 20),
                              ),
                            ],
                          ),
                          const Divider(),
                          if (notifications.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: Text(
                                  "You're all caught up!",
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          else
                            ...List.generate(notifications.length, (index) {
                              final isRead =
                                  readNotifications.contains(index);

                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    readNotifications.add(index);
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 8,
                                  ),
                                  color: isRead
                                      ? Colors.white
                                      : AppColors.lavender.withValues(
                                          alpha: 0.35,
                                        ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.notifications_active_outlined,
                                        color: AppColors.primary,
                                        size: 21,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          notifications[index],
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: AppColors.primaryDark,
                                          ),
                                        ),
                                      ),
                                      if (!isRead)
                                        Container(
                                          width: 7,
                                          height: 7,
                                          decoration: const BoxDecoration(
                                            color: AppColors.primary,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          if (unreadCount > 0) ...[
                            const Divider(),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: markAllAsRead,
                                child: const Text(
                                  'Mark all as read',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index != 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${['Home', 'Tasks', 'Flashcards', 'Pomodoro'][index]} page will be available soon',
                ),
              ),
            );
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle_outline_rounded),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.style_rounded),
            label: 'Flashcards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timer_rounded),
            label: 'Pomodoro',
          ),
        ],
      ),
    );
  }
}

// Books illustration
class _BooksIllustration extends StatelessWidget {
  const _BooksIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 105,
      height: 90,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 5,
            left: 8,
            child: Transform.rotate(
              angle: -0.12,
              child: _Book(
                width: 65,
                height: 19,
                color: const Color(0xFF9DEBD5),
              ),
            ),
          ),
          Positioned(
            bottom: 23,
            left: 17,
            child: Transform.rotate(
              angle: 0.08,
              child: _Book(
                width: 68,
                height: 20,
                color: const Color(0xFFFFC58A),
              ),
            ),
          ),
          Positioned(
            bottom: 42,
            left: 28,
            child: Transform.rotate(
              angle: -0.08,
              child: _Book(
                width: 58,
                height: 20,
                color: const Color(0xFFBBA9F2),
              ),
            ),
          ),
          const Positioned(
            top: 0,
            right: 8,
            child: Icon(
              Icons.auto_awesome_rounded,
              color: Color(0xFFFFC58A),
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}

class _Book extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const _Book({
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.15),
        ),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 5,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _ShortcutCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: AppColors.primary,
                size: 28,
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PreviewTask {
  final String title;
  final String date;
  bool isCompleted;

  PreviewTask({
    required this.title,
    required this.date,
    this.isCompleted = false,
  });
}
