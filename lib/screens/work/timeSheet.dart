import 'package:erp_project/screens/work/timeEntry.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimesheetScreen extends StatelessWidget {
  final List<String> weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  List<DateTime> getCurrentWeekDates() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(
      Duration(days: now.weekday - 1),
    ); // Monday start
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }

  // Sample task titles
  final List<String> taskTitles = [
    'Login Page',
    'Dashboard',
    'API Integration',
    'Bug Fixes',
    'Meeting',
    'Code Review',
    'Testing',
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final currentMonth = DateFormat('MMMM yyyy').format(now);
    final dates = getCurrentWeekDates();

    return Scaffold(
      //   drawer: AppDrawer(),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Color(0xFF7A2C91),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                currentMonth,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Weekday row
          Row(
            children:
                weekdays
                    .map(
                      (day) => Expanded(
                        child: Center(
                          child: Text(
                            day,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 10),

          // Date row with highlight
          Row(
            children:
                dates
                    .map(
                      (date) => Expanded(
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration:
                                date.day == now.day &&
                                        date.month == now.month &&
                                        date.year == now.year
                                    ? BoxDecoration(
                                      color: Color(0xFF7A2C91),
                                      shape: BoxShape.circle,
                                    )
                                    : null,
                            child: Text(
                              date.day.toString(),
                              style: TextStyle(
                                color:
                                    date.day == now.day &&
                                            date.month == now.month &&
                                            date.year == now.year
                                        ? Colors.white
                                        : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 16),
          Text("Tasks", textAlign: TextAlign.left),
          const SizedBox(height: 16),

          // Task list
          // Task list
          Expanded(
            child: ListView.builder(
              itemCount: taskTitles.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFEDE7F6), // Light purple background
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.task, color: Color(0xFF7A2C91)),
                    title: Text(taskTitles[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.add, color: Color(0xFF7A2C91)),
                      onPressed: () {
                        final task = taskTitles[index];
                        final day = DateFormat(
                          'EEEE',
                        ).format(now); // Current day name

                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              contentPadding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              content: SingleChildScrollView(
                                padding: const EdgeInsets.all(16),
                                child: TimesheetEntryScreen(taskTitle: task),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      //  bottomNavigationBar: const IBSBottomNavBar(),
    );
  }
}
