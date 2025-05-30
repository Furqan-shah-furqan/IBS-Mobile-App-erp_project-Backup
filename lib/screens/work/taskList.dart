
import 'package:flutter/material.dart';

class Task {
  String title;
  String project;
  String status;
  String dueDate;
  String assignedTo;
  double progress;

  Task({
    required this.title,
    required this.project,
    required this.status,
    required this.dueDate,
    required this.assignedTo,
    required this.progress,
  });
}

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  _TaskListPageState createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  List<Task> tasks = [
    Task(
      title: 'Design Homepage',
      project: 'Homepage',
      status: 'In Progress',
      dueDate: '2025-05-15',
      assignedTo: 'Ali',
      progress: 0.6,
    ),
    Task(
      title: 'Fix Login Bug',
      project: 'Login',
      status: 'To-do',
      dueDate: '2025-05-13',
      assignedTo: 'Sara',
      progress: 0.0,
    ),
  ];

  String selectedUser = 'All Users';
  String selectedProject = 'All Projects';
  String selectedStatus = 'All';

  List<String> users = ['All Users', 'Ali', 'Sara'];
  List<String> projects = ['All Projects', 'Homepage', 'Login'];
  List<String> statuses = ['All', 'To-do', 'In Progress', 'Done'];

  void markAsDone(int index) {
    setState(() {
      tasks[index].status = 'Done';
      tasks[index].progress = 1.0;
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  void editTask(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit task "${tasks[index].title}"')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = tasks.where((task) {
      final userMatch =
          selectedUser == 'All Users' || task.assignedTo == selectedUser;
      final projectMatch =
          selectedProject == 'All Projects' || task.project == selectedProject;
      final statusMatch =
          selectedStatus == 'All' || task.status == selectedStatus;
      return userMatch && projectMatch && statusMatch;
    }).toList();

    return Scaffold(
   
      body: Column(
        children: [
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
            child: ListView.builder(
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) {
                final task = filteredTasks[index];

                return Card(
                  color: Color(0xFFEDE7F6),
                  margin: EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.task,
                                    color: Color(0xFF7A2C91),
                                    size: 20,
                                  ),
                                  SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      task.title,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                        color: Color(0xFF7A2C91),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'done') {
                                  markAsDone(index);
                                } else if (value == 'edit') {
                                  editTask(index);
                                } else if (value == 'delete') {
                                  deleteTask(index);
                                }
                              },
                              itemBuilder: (BuildContext context) => [
                                PopupMenuItem<String>(
                                  value: 'done',
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle_outline,
                                        color: Colors.green,
                                      ),
                                      SizedBox(width: 8),
                                      Text('Mark as Done'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem<String>(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit, color: Colors.blueGrey),
                                      SizedBox(width: 8),
                                      Text('Edit'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem<String>(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.delete_outline,
                                        color: Colors.redAccent,
                                      ),
                                      SizedBox(width: 8),
                                      Text('Delete'),
                                    ],
                                  ),
                                ),
                              ],
                              icon: Icon(
                                Icons.more_vert,
                                color: Color(0xFF7A2C91),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 5),
                        Text("Status: ${task.status}"),
                        SizedBox(height: 5),
                        Text("Assigned to: ${task.assignedTo}"),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text("Project: ${task.project}"),
                            Spacer(),
                            Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: Color(0xFF7A2C91),
                            ),
                            SizedBox(width: 5),
                            Text(task.dueDate),
                          ],
                        ),
                        Row(
                          children: [
                            Text("Progress: ${(task.progress * 100).toInt()}%"),
                            Expanded(
                              child: Slider(
                                value: task.progress,
                                onChanged: (value) {
                                  setState(() {
                                    task.progress = value;
                                  });
                                },
                                activeColor: Color(0xFF7A2C91),
                                inactiveColor: Color(
                                  0xFF7A2C91,
                                ).withOpacity(0.3),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

    );
  }
}
