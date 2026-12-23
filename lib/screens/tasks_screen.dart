
import 'package:flutter/material.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String selectedFilter = 'All';

  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Complete Software Engineering Assignment',
      'date': DateTime(2026, 12, 24),
      'time': const TimeOfDay(hour: 10, minute: 0),
      'priority': 'High',
      'completed': false,
    },
    {
      'title': 'Study for Flutter Exam',
      'date': DateTime(2026, 12, 25),
      'time': const TimeOfDay(hour: 14, minute: 30),
      'priority': 'Medium',
      'completed': false,
    },
    {
      'title': 'Read Chapter 3',
      'date': DateTime(2026, 12, 26),
      'time': const TimeOfDay(hour: 9, minute: 0),
      'priority': 'Low',
      'completed': true,
    },
  ];

  List<Map<String, dynamic>> get filteredTasks {
    if (selectedFilter == 'Pending') {
      return tasks.where((task) => !task['completed']).toList();
    }

    if (selectedFilter == 'Completed') {
      return tasks.where((task) => task['completed']).toList();
    }

    return tasks;
  }

  String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String formatTime(TimeOfDay time) {
    return time.format(context);
  }

  void toggleTask(Map<String, dynamic> task) {
    setState(() {
      task['completed'] = !task['completed'];
    });
  }

  // Add or Edit Task
  Future<void> showTaskDialog({Map<String, dynamic>? task}) async {
    final isEditing = task != null;

    final controller = TextEditingController(
      text: isEditing ? task['title'] : '',
    );

    String priority = isEditing ? task['priority'] : 'Medium';

    DateTime selectedDate =
        isEditing ? task['date'] : DateTime.now();

    TimeOfDay selectedTime =
        isEditing ? task['time'] : TimeOfDay.now();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(isEditing ? 'Edit Task' : 'Add New Task'),

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        labelText: 'Task Title',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 15),

                    DropdownButtonFormField<String>(
                      value: priority,
                      decoration: const InputDecoration(
                        labelText: 'Priority',
                        border: OutlineInputBorder(),
                      ),
                      items: ['Low', 'Medium', 'High']
                          .map((value) => DropdownMenuItem(
                                value: value,
                                child: Text(value),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            priority = value;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 15),

                    // Select Date
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_month),
                      title: const Text('Due Date'),
                      subtitle: Text(formatDate(selectedDate)),
                      trailing: const Icon(Icons.edit_calendar),
                      onTap: () async {
                        final date = await showDatePicker(
                          context: dialogContext,
                          initialDate: selectedDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );

                        if (date != null) {
                          setDialogState(() {
                            selectedDate = date;
                          });
                        }
                      },
                    ),

                    // Select Time
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.access_time),
                      title: const Text('Due Time'),
                      subtitle: Text(formatTime(selectedTime)),
                      trailing: const Icon(Icons.edit),
                      onTap: () async {
                        final time = await showTimePicker(
                          context: dialogContext,
                          initialTime: selectedTime,
                        );

                        if (time != null) {
                          setDialogState(() {
                            selectedTime = time;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  onPressed: () {
                    if (controller.text.trim().isEmpty) return;

                    setState(() {
                      if (isEditing) {
                        task['title'] = controller.text.trim();
                        task['priority'] = priority;
                        task['date'] = selectedDate;
                        task['time'] = selectedTime;
                      } else {
                        tasks.add({
                          'title': controller.text.trim(),
                          'date': selectedDate,
                          'time': selectedTime,
                          'priority': priority,
                          'completed': false,
                        });
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: Text(
                    isEditing ? 'Save Changes' : 'Add Task',
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    controller.dispose();
  }

  // Delete Task
  void deleteTask(Map<String, dynamic> task) {
    setState(() {
      tasks.remove(task);
    });
  }

  // Three Dots Menu
  Widget taskMenu(Map<String, dynamic> task) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        if (value == 'edit') {
          showTaskDialog(task: task);
        } else if (value == 'delete') {
          deleteTask(task);
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 10),
              Text('Edit Task'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 10),
              Text('Delete Task'),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => showTaskDialog(),
            icon: const Icon(Icons.add_circle, size: 30),
          ),
          const SizedBox(width: 12),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manage your daily tasks',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // Filters
            Row(
              children: ['All', 'Pending', 'Completed'].map((filter) {
                final isSelected = selectedFilter == filter;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      selectedColor: const Color(0xFF5636C5),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            Text(
              '${filteredTasks.length} Tasks',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Scrollable Tasks
            Expanded(
              child: filteredTasks.isEmpty
                  ? const Center(
                      child: Text('No tasks found'),
                    )
                  : ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 15),
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TaskCard(
                                title: task['title'],
                                date:
                                    '${formatDate(task['date'])} • ${formatTime(task['time'])}',
                                priority: task['priority'],
                                isCompleted: task['completed'],
                                onChanged: () => toggleTask(task),
                              ),
                            ),
                            taskMenu(task),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

    );
  }
}
