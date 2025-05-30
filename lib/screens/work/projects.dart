import 'package:flutter/material.dart';

class Project {
  String name;
  String status;
  String dueDate;
  String assignedTo;
  double progress;

  Project({
    required this.name,
    required this.status,
    required this.dueDate,
    required this.assignedTo,
    required this.progress,
  });
}

class ProjectListPage extends StatefulWidget {
  const ProjectListPage({super.key});

  @override
  _ProjectListPageState createState() => _ProjectListPageState();
}

class _ProjectListPageState extends State<ProjectListPage> {
  List<Project> projects = [
    Project(
      name: 'Homepage',
      status: 'In Progress',
      dueDate: '2025-06-01',
      assignedTo: 'Ali',
      progress: 0.5,
    ),
    Project(
      name: 'Login Module',
      status: 'To-do',
      dueDate: '2025-05-30',
      assignedTo: 'Sara',
      progress: 0.0,
    ),
  ];

  String selectedUser = 'All Users';
  String selectedStatus = 'All';

  List<String> users = ['All Users', 'Ali', 'Sara'];
  List<String> statuses = ['All', 'To-do', 'In Progress', 'Done'];

  void deleteProject(int index) {
    setState(() {
      projects.removeAt(index);
    });
  }

  void editProject(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit project "${projects[index].name}"')),
    );
  }

  void openProjectHub(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening Project Hub for "${projects[index].name}"')),
    );
  }

  void openGanttChart(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening Gantt Chart for "${projects[index].name}"')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProjects = projects.where((project) {
      final userMatch =
          selectedUser == 'All Users' || project.assignedTo == selectedUser;
      final statusMatch =
          selectedStatus == 'All' || project.status == selectedStatus;
      return userMatch && statusMatch;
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
              itemCount: filteredProjects.length,
              itemBuilder: (context, index) {
                final project = filteredProjects[index];

                return Card(
                  color: Color(0xFFEDE7F6),
                  margin: EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title & Actions
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.work, color: Color(0xFF7A2C91), size: 20),
                                SizedBox(width: 5),
                                Text(
                                  project.name,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF7A2C91),
                                  ),
                                ),
                              ],
                            ),
                            PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'edit') {
                                  editProject(index);
                                } else if (value == 'hub') {
                                  openProjectHub(index);
                                } else if (value == 'gantt') {
                                  openGanttChart(index);
                                } else if (value == 'delete') {
                                  deleteProject(index);
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit, color: Colors.blueGrey),
                                      SizedBox(width: 8),
                                      Text('Edit'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'hub',
                                  child: Row(
                                    children: [
                                      Icon(Icons.dashboard, color: Colors.indigo),
                                      SizedBox(width: 8),
                                      Text('Open Project Hub'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'gantt',
                                  child: Row(
                                    children: [
                                      Icon(Icons.timeline, color: Colors.purple),
                                      SizedBox(width: 8),
                                      Text('Open Gantt Chart'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete_outline, color: Colors.red),
                                      SizedBox(width: 8),
                                      Text('Delete'),
                                    ],
                                  ),
                                ),
                              ],
                              icon: Icon(Icons.more_vert, color: Color(0xFF7A2C91)),
                            ),
                          ],
                        ),

                        SizedBox(height: 8),
                        Text("Status: ${project.status}"),
                        SizedBox(height: 4),
                           Row(
                          children: [
                            Text("Assigned to: ${project.assignedTo}"),
                            Spacer(),
                            Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: Color(0xFF7A2C91),
                            ),
                            SizedBox(width: 5),
                            Text(project.dueDate),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Text("Progress: ${(project.progress * 100).toInt()}%"),
                            Expanded(
                              child: Slider(
                                value: project.progress,
                                onChanged: (value) {
                                  setState(() {
                                    project.progress = value;
                                  });
                                },
                                activeColor: Color(0xFF7A2C91),
                                inactiveColor: Color(0xFF7A2C91).withOpacity(0.3),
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
