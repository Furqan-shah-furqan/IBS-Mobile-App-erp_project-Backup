import 'package:flutter/material.dart';

class LeadListScreen extends StatefulWidget {
  @override
  _LeadListScreenState createState() => _LeadListScreenState();
}

class _LeadListScreenState extends State<LeadListScreen> {
  TextEditingController searchController = TextEditingController();
  String selectedStatus = 'All';

  List<String> statuses = [
    'All',
    'Cold Leads',
    'Ongoing Discussions',
    'Negotiations Phase',
    'Documentation Phase',
    'Deal Won',
    'Deal Lost',
  ];

  List<Map<String, dynamic>> allLeads = [
    {
      'name': 'John Doe',
      'email': 'john@example.com',
      'mobile': '1234567890',
      'leadValue': 5000,
      'createdDate': '2025-05-29',
      'nextFollowUp': true,
      'leadAgent': 'Admin',
      'status': 'Cold Leads',
    },
    {
      'name': 'Jane Smith',
      'email': 'jane@example.com',
      'mobile': '0987654321',
      'leadValue': 7500,
      'createdDate': '2025-05-28',
      'nextFollowUp': false,
      'leadAgent': 'Admin',
      'status': 'Negotiations Phase',
    },
    // Add more leads here
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredLeads = allLeads.where((lead) {
      final query = searchController.text.toLowerCase();
      final matchesSearch = lead['name'].toLowerCase().contains(query) ||
          lead['email'].toLowerCase().contains(query) ||
          lead['mobile'].contains(query);

      final matchesStatus = selectedStatus == 'All' ||
          lead['status'] == selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Leads"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: "Search by name, email or mobile",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onChanged: (_) => setState(() {}),
            ),
            SizedBox(height: 10),

            // Status Dropdown
            DropdownButtonFormField<String>(
              value: selectedStatus,
              items: statuses
                  .map((status) => DropdownMenuItem(
                        child: Text(status),
                        value: status,
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedStatus = value!;
                });
              },
              decoration: InputDecoration(
                labelText: 'Filter by Status',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            SizedBox(height: 10),

            // Lead List
            Expanded(
              child: ListView.builder(
                itemCount: filteredLeads.length,
                itemBuilder: (context, index) {
                  final lead = filteredLeads[index];
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text('${lead['name']} - ₹${lead['leadValue']}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Email: ${lead['email']}'),
                          Text('Mobile: ${lead['mobile']}'),
                          Text('Created: ${lead['createdDate']}'),
                          Text('Next Follow-up: ${lead['nextFollowUp'] ? 'Yes' : 'No'}'),
                          Text('Agent: ${lead['leadAgent']}'),
                          Text('Status: ${lead['status']}'),
                        ],
                      ),
                      isThreeLine: true,
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          // Handle view/edit/delete
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(value: 'view', child: Text('View')),
                          PopupMenuItem(value: 'edit', child: Text('Edit')),
                          PopupMenuItem(value: 'delete', child: Text('Delete')),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}