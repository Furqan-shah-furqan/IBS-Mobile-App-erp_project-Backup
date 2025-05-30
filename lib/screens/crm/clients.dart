import 'package:flutter/material.dart';

class ClientListScreen extends StatefulWidget {
  @override
  _ClientListScreenState createState() => _ClientListScreenState();
}

class _ClientListScreenState extends State<ClientListScreen> {
  TextEditingController searchController = TextEditingController();
  String selectedStatus = 'All';

  List<String> statuses = ['All', 'Active', 'Deactive'];

  List<Map<String, dynamic>> allClients = [
    {
      'name': 'ABC Corp',
      'email': 'contact@abccorp.com',
      'status': 'Active',
      'createdDate': '2025-05-20',
    },
    {
      'name': 'XYZ Ltd',
      'email': 'info@xyz.com',
      'status': 'Deactive',
      'createdDate': '2025-05-10',
    },
    // Add more clients here
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredClients = allClients.where((client) {
      final query = searchController.text.toLowerCase();
      final matchesSearch = client['name'].toLowerCase().contains(query) ||
          client['email'].toLowerCase().contains(query);

      final matchesStatus = selectedStatus == 'All' ||
          client['status'] == selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Clients"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: "Search by name or email",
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

            // Client List
            Expanded(
              child: ListView.builder(
                itemCount: filteredClients.length,
                itemBuilder: (context, index) {
                  final client = filteredClients[index];
                  return Card(
                    elevation: 2,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(client['name']),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Email: ${client['email']}'),
                          Text('Status: ${client['status']}'),
                          Text('Created: ${client['createdDate']}'),
                        ],
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          // Handle view/edit/delete actions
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