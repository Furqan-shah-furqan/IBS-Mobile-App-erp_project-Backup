// import 'package:flutter/material.dart';

// class AppDrawer extends StatelessWidget {
//   const AppDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       backgroundColor: Colors.white,
//       child: Column(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF7A2C91), Color(0xFF1C2A6D)],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: SafeArea(
//               bottom: false,
//               child: DrawerHeader(
//                 decoration: const BoxDecoration(border: Border(bottom: BorderSide.none)),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircleAvatar(
//                       radius: 40,
//                       backgroundColor: Colors.white.withOpacity(0.2),
//                       child: const Icon(Icons.person, size: 40, color: Colors.white),
//                     ),
//                     const SizedBox(height: 10),
//                     const Text(
//                       'John Doe',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Container(
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
//               ),
//               child: ListView(
//                 padding: const EdgeInsets.only(top: 16),
//                 children: [
//                   _buildDrawerItem(context, 'Dashboard', Icons.dashboard, () {}),
//                   _buildDrawerItem(context, 'Inbox', Icons.inbox, () {}),
//                   _buildDrawerItem(context, 'Work', Icons.work, () {}),
//                   _buildDrawerItem(context, 'Calendar', Icons.calendar_today, () {}),
//                   _buildDrawerItem(context, 'Planner', Icons.event_note, () {}),
//                   _buildDrawerItem(context, 'HRM', Icons.people, () {}),
//                   _buildDrawerItem(context, 'Reports', Icons.bar_chart, () {}),
//                   _buildDrawerItem(context, 'Profile', Icons.person, () {}),
//                   _buildDrawerItem(context, 'Settings', Icons.settings, () {}),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDrawerItem(
//     BuildContext context,
//     String title,
//     IconData icon,
//     VoidCallback onTap,
//   ) {
//     return ListTile(
//       leading: Icon(icon, color: const Color(0xFF7A2C91)),
//       title: Text(title, style: const TextStyle(color: Colors.black87)),
//       onTap: onTap,
//     );
//   }
// }


import 'package:erp_project/screens/dashboard/dashboard_screen.dart';
import 'package:erp_project/screens/inbox/inbox_screen.dart';
import 'package:erp_project/screens/work/taskBoard.dart';
import 'package:erp_project/screens/work/taskList.dart';
import 'package:erp_project/screens/work/timeSheet.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7A2C91), Color(0xFF1C2A6D)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            accountName: Text(
              "John Doe",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text("john.doe@example.com"),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/images/user_profile.jpg'),
              backgroundColor: Colors.white,
            ),
          ),
          _buildTile(context, 'Dashboard', Icons.dashboard),
          _buildTile(context, 'Inbox', Icons.inbox),
          ExpansionTile(
            leading: const Icon(Icons.work),
            title: const Text('Work'),
            children: [
              _buildTile(context, 'Task Board', Icons.view_kanban),
              _buildTile(context, 'Task List', Icons.list),
              _buildTile(context, 'Time Sheets', Icons.access_time),
              _buildTile(context, 'Time Entries', Icons.timer),
              _buildTile(context, 'Projects', Icons.folder),
            ],
          ),
          _buildTile(context, 'Calendar', Icons.calendar_today),
          _buildTile(context, 'Planner', Icons.event_note),
          ExpansionTile(
            leading: const Icon(Icons.people),
            title: const Text('HRM'),
            children: [
              _buildTile(context, 'Employees', Icons.person),
              _buildTile(context, 'Managers', Icons.supervisor_account),
            ],
          ),
          ExpansionTile(
            leading: const Icon(Icons.beach_access),
            title: const Text('Leaves'),
            children: [
              _buildTile(context, 'Employees', Icons.person_outline),
              _buildTile(context, 'Managers', Icons.admin_panel_settings),
            ],
          ),
          _buildTile(context, 'Attendance', Icons.check_box),
          ExpansionTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text('Reports'),
            children: [
              _buildTile(context, 'Productivity', Icons.show_chart),
              _buildTile(context, 'Utilization', Icons.pie_chart),
              _buildTile(context, 'Time Sheet Usage', Icons.schedule),
              _buildTile(context, 'Work', Icons.work_outline),
              _buildTile(context, 'Profitability', Icons.monetization_on),
              _buildTile(context, 'Auto Tracker', Icons.track_changes),
              _buildTile(context, 'Tracker User Activity', Icons.person_pin),
              _buildTile(context, 'Team Productivity Report', Icons.group),
              _buildTile(context, 'Productivity Goal Report', Icons.flag),
            ],
          ),
          _buildTile(context, 'Profile', Icons.account_circle),
          _buildTile(context, 'Task/Action Hub', Icons.hub),
          _buildTile(context, 'Project Hub', Icons.business),
        ],
      ),
    );
  }

  Widget _buildTile(BuildContext context, String title, IconData icon) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isHovered = false;

        return MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          child: Container(
            child: ListTile(
              leading: Icon(icon),
              title: Text(title),
              hoverColor: const Color(0xFFFFE6EE),
              onTap: () {
                Navigator.pop(context); // Close the drawer

                if (title == 'Inbox') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InboxScreen(),
                    ),
                  );
                } else if (title == 'Dashboard') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DashboardScreen(),
                    ),
                  );
                } else if (title == 'Task List') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TaskListPage()),
                  );
                } else if (title == 'Task Board') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TaskBoardScreen()),
                  );
                } else if (title == 'Time Sheets') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TimesheetScreen()),
                  );
                } else {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Tapped $title')));
                }
              },
            ),
          ),
        );
      },
    );
  }
}
