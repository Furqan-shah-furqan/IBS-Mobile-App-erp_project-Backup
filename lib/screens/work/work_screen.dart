import 'package:erp_project/navigation/app_routes.dart';
import 'package:erp_project/screens/work/projects.dart';
import 'package:erp_project/screens/work/taskList.dart';
import 'package:erp_project/screens/work/timeEntries_screen.dart';
import 'package:erp_project/screens/work/timeSheet.dart';
import 'package:erp_project/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:erp_project/widgets/bottom_nav_bar.dart';

class WorkScreen extends StatefulWidget {
  const WorkScreen({super.key});

  @override
  State<WorkScreen> createState() => _WorkScreenState();
}

class _WorkScreenState extends State<WorkScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Theme.of(context).primaryColor, // Gradient base
    drawer: const AppDrawer(),
    appBar: _buildAppBar(), // Keep your custom icon drawer + icons
    body: Column(
      children: [
        // Gradient Greeting Section
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF7A2C91),
               Color(0xFF1C2A6D), ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 8),
              Text(
                'Hello John 👋',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Your Work Overview',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),

        // White Container with Tabs
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Custom Styled TabBar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black54,
                    tabs: const [
                      Tab(text: 'Tasks'),
                      Tab(text: 'Time Entries'),
                      Tab(text: 'Time Sheets'),
                      Tab(text: 'Projects'),
                    ],
                  ),
                ),

                // Tab Content Area
                const SizedBox(height: 8),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        const TaskListPage(),
                        TimeEntriesScreen(),
                        TimesheetScreen(),
                        const ProjectListPage(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      elevation: 0,
      actions: [
        IconButton(
          color: Colors.white,
          icon: const Badge(label: Text('3'), child: Icon(Icons.notifications)),
          onPressed: () {},
        ),
        IconButton(
          color: Colors.white,
          icon: const Icon(Icons.help_outline),
          onPressed: () {},
        ),
      ],
      leading: Builder(
        builder:
            (context) => IconButton(
              icon: Container(
                padding: const EdgeInsets.all(2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 2,
                      width: 18,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Container(
                      height: 2,
                      width: 14,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Container(
                      height: 2,
                      width: 18,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class WorkScreen extends StatelessWidget {
//   const WorkScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Gradient Header
//           Container(
//             width: double.infinity,
//             height: 220,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF7A2C91), Color(0xFF1C2A6D)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: const Padding(
//               padding: EdgeInsets.only(top: 60, left: 22),
//               child: Text(
//                 'Header Title',
//                 style: TextStyle(
//                   fontSize: 26,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 1,
//                 ),
//               ),
//             ),
//           ),

//           // White Body Container
//           Padding(
//             padding: const EdgeInsets.only(top: 180),
//             child: Container(
//               width: double.infinity,
//               height: double.infinity,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(32),
//                   topRight: Radius.circular(32),
//                 ),
//               ),
//               child: const Center(
//                 child: Text(
//                   'Content goes here',
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

