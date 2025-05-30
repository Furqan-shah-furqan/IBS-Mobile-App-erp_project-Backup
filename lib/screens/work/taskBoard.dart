
import 'package:flutter/material.dart';

class Task {
  final String id;
  final String title;
  final String assignedTo;
  final DateTime startDate;
  final Duration duration;

  Task({
    required this.id,
    required this.title,
    required this.assignedTo,
    required this.startDate,
    required this.duration,
  });
}

class TaskBoardScreen extends StatefulWidget {
  const TaskBoardScreen({super.key});

  @override
  _TaskBoardScreenState createState() => _TaskBoardScreenState();
}

class _TaskBoardScreenState extends State<TaskBoardScreen> {
  List<Task> plannedTasks = [
    Task(
      id: '1',
      title: 'Design UI ',
      assignedTo: 'Alice ',
      startDate: DateTime(2025, 5, 10),
      duration: Duration(hours: 5),
    ),
    Task(
      id: '8',
      title: 'Design UI ',
      assignedTo: 'Alice ',
      startDate: DateTime(2025, 5, 10),
      duration: Duration(hours: 5),
    ),
  ];

  List<Task> inProgressTasks = [
    Task(
      id: '3',
      title: 'Design UI ',
      assignedTo: 'Alice',
      startDate: DateTime(2025, 5, 10),
      duration: Duration(hours: 5),
    ),
  ];

  List<Task> needsAttentionTasks = [
    Task(
      id: '4',
      title: 'Design UI ',
      assignedTo: 'Alice',
      startDate: DateTime(2025, 5, 10),
      duration: Duration(hours: 5),
    ),
  ];

  List<Task> completedTasks = [
    Task(
      id: '6',
      title: 'Write API ',
      assignedTo: 'Bob',
      startDate: DateTime(2025, 5, 11),
      duration: Duration(hours: 8),
    ),
  ];

  void _removeTaskFromAll(Task task) {
    plannedTasks.removeWhere((t) => t.id == task.id);
    inProgressTasks.removeWhere((t) => t.id == task.id);
    needsAttentionTasks.removeWhere((t) => t.id == task.id);
    completedTasks.removeWhere((t) => t.id == task.id);
  }

  void _moveTask(Task task, String targetColumn) {
    setState(() {
      _removeTaskFromAll(task);
      switch (targetColumn) {
        case 'Planned':
          plannedTasks.add(task);
          break;
        case 'In Progress':
          inProgressTasks.add(task);
          break;
        case 'Needs Attention':
          needsAttentionTasks.add(task);
          break;
        case 'Completed':
          completedTasks.add(task);
          break;
      }
    });
  }

  IconData _getColumnIcon(String title) {
    switch (title) {
      case 'Planned':
        return Icons.event_note;
      case 'In Progress':
        return Icons.autorenew;
      case 'Needs Attention':
        return Icons.error_outline;
      case 'Completed':
        return Icons.check_circle_outline;
      default:
        return Icons.help_outline;
    }
  }

  String selectedUser = 'All Users';
  String selectedProject = 'All Projects';
  String selectedStatus = 'All';

  List<String> users = ['All Users', 'Ali', 'Sara'];
  List<String> projects = ['All Projects', 'Homepage', 'Login'];
  List<String> statuses = ['All', 'To-do', 'In Progress', 'Done'];

  Widget buildTaskCard(Task task) {
    return Draggable<Task>(
      data: task,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: 200,
          child: Card(
            child: ListTile(
              title: Text(task.title),
              subtitle: Text("Assigned to: ${task.assignedTo}"),
            ),
          ),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.5, child: taskCard(task)),
      child: taskCard(task),
    );
  }

  Widget taskCard(Task task) {
    return SizedBox(
      width: 220,
      child: Card(
        color: Color(0xFFEDE7F6),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.task, size: 20, color: Color(0xFF7A2C91)),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7A2C91),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text("Assigned to: ${task.assignedTo}"),
              Text("Start: ${_formatDate(task.startDate)}"),
              Text("Duration: ${_formatDuration(task.duration)}"),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildColumn(String title, List<Task> tasks, Color bgColor) {
    return DragTarget<Task>(
      onAcceptWithDetails: (details) => _moveTask(details.data, title),

      builder: (context, candidateData, rejectedData) => Container(
        width: 280,
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _getColumnIcon(title),
                    size: 20,
                    color: Color(0xFF7A2C91),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7A2C91),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return buildTaskCard(tasks[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // drawer: AppDrawer(),
      body: Column(
        children: [
          // CustomHeader(
          //   prefixIcon: Icons.search,
          //   hintText: 'Search tasks',
          //   buttonText: 'Search',
          //   onSubmit: () {},
          // ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(
              children: [
                // User Dropdown
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedUser,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person, color: Color(0xFF7A2C91)),
                      labelText: 'User',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 4),
                    ),
                    items: users.map((user) {
                      return DropdownMenuItem<String>(
                        value: user,
                        child: Text(user),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedUser = value!;
                      });
                    },
                  ),
                ),
                SizedBox(width: 8),

                // Project Dropdown
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedProject,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.work, color: Color(0xFF7A2C91)),
                      labelText: 'Project',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 4),
                    ),
                    items: projects.map((project) {
                      return DropdownMenuItem<String>(
                        value: project,
                        child: Text(project),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedProject = value!;
                      });
                    },
                  ),
                ),
                SizedBox(width: 8),

                // Status Dropdown
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedStatus,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.flag, color: Color(0xFF7A2C91)),
                      labelText: 'Status',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 4),
                    ),
                    items: statuses.map((status) {
                      return DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedStatus = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: MediaQuery.of(context).size.width,
                ),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildColumn(
                        'Planned',
                        plannedTasks,
                        Colors.lightBlue.shade100,
                      ),
                      buildColumn(
                        'In Progress',
                        inProgressTasks,
                        Colors.orange.shade100,
                      ),
                      buildColumn(
                        'Needs Attention',
                        needsAttentionTasks,
                        Colors.red.shade100,
                      ),
                      buildColumn(
                        'Completed',
                        completedTasks,
                        Colors.green.shade100,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
     // bottomNavigationBar: const IBSBottomNavBar(),
    );
  }
}

String _formatDate(DateTime date) {
  return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
}

String _formatDuration(Duration d) {
  return "${d.inHours}h ${d.inMinutes.remainder(60)}m";
}
