import 'package:flutter/material.dart';

class TimeEntry {
  final String title;
  final String date;
  final String user;
  final String activityType;
  final String entryType;
  final String duration;

  TimeEntry({
    required this.title,
    required this.date,
    required this.user,
    required this.activityType,
    required this.entryType,
    required this.duration,
  });
}

class TimeEntriesScreen extends StatefulWidget {
  @override
  _TimeEntriesScreenState createState() => _TimeEntriesScreenState();
}

class _TimeEntriesScreenState extends State<TimeEntriesScreen> {
  TextEditingController searchController = TextEditingController();

  List<TimeEntry> allEntries = [
    TimeEntry(
      title: 'UI Design',
      date: '2025-05-28',
      user: 'Alice',
      activityType: 'Design',
      entryType: 'Task',
      duration: '2h 30m',
    ),
    TimeEntry(
      title: 'Client Meeting',
      date: '2025-05-28',
      user: 'Bob',
      activityType: 'Productive',
      entryType: 'Event',
      duration: '1h',
    ),
    TimeEntry(
      title: 'API Integration',
      date: '2025-05-27',
      user: 'Charlie',
      activityType: 'Productive',
      entryType: 'Task',
      duration: '3h',
    ),
  ];

  List<TimeEntry> filteredEntries = [];

  String selectedUser = 'All Users';
  String selectedTask = 'All Tasks';
  String selectedActivityType = 'All Activities';
  String selectedEntryType = 'All Types';

  List<String> usersList = [];
  List<String> tasksList = [];
  List<String> activityTypes = ['All Activities', 'Productive', 'Design'];
  List<String> entryTypes = ['All Types', 'Task', 'Event'];

  @override
  void initState() {
    super.initState();
    usersList = ['All Users', ...allEntries.map((e) => e.user).toSet()];
    tasksList = ['All Tasks', ...allEntries.map((e) => e.title).toSet()];
    filteredEntries = allEntries;
  }

  void filterEntries() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredEntries = allEntries.where((entry) {
        return (selectedUser == 'All Users' || entry.user == selectedUser) &&
            (selectedTask == 'All Tasks' || entry.title == selectedTask) &&
            (selectedActivityType == 'All Activities' || entry.activityType == selectedActivityType) &&
            (selectedEntryType == 'All Types' || entry.entryType == selectedEntryType) &&
            (entry.title.toLowerCase().contains(query) || entry.user.toLowerCase().contains(query));
      }).toList();
    });
  }

  Widget _styledDropdown({
    required String value,
    required List<String> items,
    required IconData icon,
    required String label,
    required void Function(String?) onChanged,
  }) {
    return Expanded(
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Color(0xFF7A2C91)),
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        items: items.map((val) {
          return DropdownMenuItem(value: val, child: Text(val));
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Time Entries"),
        backgroundColor: Color(0xFF7A2C91),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    labelText: "Search by title or user",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (_) => filterEntries(),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    _styledDropdown(
                      value: selectedUser,
                      items: usersList,
                      icon: Icons.person,
                      label: 'User',
                      onChanged: (val) {
                        selectedUser = val!;
                        filterEntries();
                      },
                    ),
                    SizedBox(width: 8),
                    _styledDropdown(
                      value: selectedTask,
                      items: tasksList,
                      icon: Icons.task,
                      label: 'Task',
                      onChanged: (val) {
                        selectedTask = val!;
                        filterEntries();
                      },
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    _styledDropdown(
                      value: selectedActivityType,
                      items: activityTypes,
                      icon: Icons.flash_on,
                      label: 'Activity',
                      onChanged: (val) {
                        selectedActivityType = val!;
                        filterEntries();
                      },
                    ),
                    SizedBox(width: 8),
                    _styledDropdown(
                      value: selectedEntryType,
                      items: entryTypes,
                      icon: Icons.event,
                      label: 'Entry Type',
                      onChanged: (val) {
                        selectedEntryType = val!;
                        filterEntries();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredEntries.length,
              itemBuilder: (context, index) {
                final entry = filteredEntries[index];
                return Card(
                  color: Color(0xFFEDE7F6),
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title & Menu
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.access_time, color: Color(0xFF7A2C91), size: 20),
                                SizedBox(width: 5),
                                Text(
                                  entry.title,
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
                                // Handle options
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'modify',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit, color: Colors.blueGrey),
                                      SizedBox(width: 8),
                                      Text('Modify'),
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
                         Text("User: ${entry.user}"),
                           Row(
                          children: [
                            Text("Activity: ${entry.activityType}"),
                            Spacer(),
                            Icon(
                              Icons.timer,
                              size: 16,
                              color: Color(0xFF7A2C91),
                            ),
                            SizedBox(width: 5),
                           Text("Duration: ${entry.duration}"),
                          ],
                        ),
                          Row(
                          children: [
                            Text("Entry Type: ${entry.entryType}"),
                            Spacer(),
                            Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: Color(0xFF7A2C91),
                            ),
                            SizedBox(width: 5),
                           Text("Date: ${entry.date}"),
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
