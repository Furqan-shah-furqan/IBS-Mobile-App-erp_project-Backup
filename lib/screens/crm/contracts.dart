import 'package:flutter/material.dart';

class ContractListScreen extends StatefulWidget {
  @override
  _ContractListScreenState createState() => _ContractListScreenState();
}

class _ContractListScreenState extends State<ContractListScreen> {
  TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> allContracts = [
    {
      'id': 101,
      'subject': 'Website Development',
      'client': 'ABC Corp',
      'project': 'Corporate Website',
      'amount': 15000,
      'startDate': '2025-05-01',
      'endDate': '2025-06-15',
    },
    {
      'id': 102,
      'subject': 'Mobile App',
      'client': 'XYZ Ltd',
      'project': 'Sales CRM',
      'amount': 22000,
      'startDate': '2025-04-15',
      'endDate': '2025-07-30',
    },
    // Add more contracts here
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredContracts = allContracts.where((contract) {
      final query = searchController.text.toLowerCase();
      return contract['subject'].toLowerCase().contains(query) ||
          contract['client'].toLowerCase().contains(query) ||
          contract['project'].toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Contracts"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: "Search by subject, client or project",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onChanged: (_) => setState(() {}),
            ),
            SizedBox(height: 10),

            // Contract List
            Expanded(
              child: ListView.builder(
                itemCount: filteredContracts.length,
                itemBuilder: (context, index) {
                  final contract = filteredContracts[index];
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text('ID: ${contract['id']} - ${contract['subject']}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Client: ${contract['client']}'),
                          Text('Project: ${contract['project']}'),
                          Text('Amount: ₹${contract['amount']}'),
                          Text('Start: ${contract['startDate']}'),
                          Text('End: ${contract['endDate']}'),
                        ],
                      ),
                      isThreeLine: true,
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          // Handle actions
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
            ),
          ],
        ),
      ),
    );
  }
}