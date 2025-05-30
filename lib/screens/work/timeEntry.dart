// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class TimesheetEntryScreen extends StatefulWidget {
//   final String taskTitle;

//   TimesheetEntryScreen({required this.taskTitle});

//   @override
//   _TimesheetEntryScreenState createState() => _TimesheetEntryScreenState();
// }

// class _TimesheetEntryScreenState extends State<TimesheetEntryScreen> {
//   final _formKey = GlobalKey<FormState>();
//   String description = '';
//   TimeOfDay? startTime;
//   TimeOfDay? endTime;
//   DateTime? startDate;
// DateTime? endDate;

//   String activity = 'Productive';

//   Future<void> _pickTime(Function(TimeOfDay) onTimePicked) async {
//     final time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//     if (time != null) onTimePicked(time);
//   }

// Future<void> _pickStartDate() async {
//   final now = DateTime.now();
//   final picked = await showDatePicker(
//     context: context,
//     initialDate: startDate ?? now,
//     firstDate: DateTime(now.year - 1),
//     lastDate: DateTime(now.year + 1),
//   );
//   if (picked != null) setState(() => startDate = picked);
// }

// Future<void> _pickEndDate() async {
//   final now = DateTime.now();
//   final picked = await showDatePicker(
//     context: context,
//     initialDate: endDate ?? (startDate ?? now),
//     firstDate: startDate ?? DateTime(now.year - 1),
//     lastDate: DateTime(now.year + 1),
//   );
//   if (picked != null) setState(() => endDate = picked);
// }

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Text(
//                 "Add Time Entry",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 20,
//                   color: Color(0xFF7A2C91),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//             Text(
//               "Task: ${widget.taskTitle}",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               "Select Date",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 6),
//             OutlinedButton.icon(
//               onPressed: _pickDate,
//               icon: Icon(Icons.calendar_today),
//               label: Text(
//                 selectedDate == null
//                     ? 'Pick a date'
//                     : DateFormat('dd-MM-yyyy').format(selectedDate!),
//               ),
//               style: OutlinedButton.styleFrom(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 side: BorderSide(color: Colors.grey.shade300),
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 12,
//                   horizontal: 16,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               "Description",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 6),
//             TextFormField(
//               maxLines: 5, // Makes the field taller
//               minLines: 3, // Optional: sets minimum visible lines
//               decoration: InputDecoration(
//                 hintText: 'Enter description...',
//                 contentPadding: const EdgeInsets.all(14),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onSaved: (val) => description = val ?? '',
//               validator: (val) =>
//                   val == null || val.isEmpty ? 'Enter a description' : null,
//             ),

//             const SizedBox(height: 20),
//             const Text("Time", style: TextStyle(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 6),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton.icon(
//                     onPressed: () =>
//                         _pickTime((time) => setState(() => startTime = time)),
//                     icon: Icon(Icons.access_time),
//                     label: Text(
//                       startTime == null
//                           ? "Start Time"
//                           : startTime!.format(context),
//                     ),
//                     style: OutlinedButton.styleFrom(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       side: BorderSide(color: Colors.grey.shade300),
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 12,
//                         horizontal: 16,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: OutlinedButton.icon(
//                     onPressed: () =>
//                         _pickTime((time) => setState(() => endTime = time)),
//                     icon: Icon(Icons.access_time),
//                     label: Text(
//                       endTime == null ? "End Time" : endTime!.format(context),
//                     ),
//                     style: OutlinedButton.styleFrom(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       side: BorderSide(color: Colors.grey.shade300),
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 12,
//                         horizontal: 16,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               "Activity Type",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 6),
//             DropdownButtonFormField<String>(
//               value: activity,
//               decoration: InputDecoration(
//                 contentPadding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 14,
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               items: ['Productive', 'Unproductive'].map((type) {
//                 return DropdownMenuItem(value: type, child: Text(type));
//               }).toList(),
//               onChanged: (val) => setState(() => activity = val!),
//             ),
//             const SizedBox(height: 30),
//             Center(
//               child: SizedBox(
//                 width: 120,
//                 height: 45,
//                 child: ElevatedButton(
//                   onPressed: _submit,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.transparent,
//                     shadowColor: Colors.transparent,
//                     padding: EdgeInsets.zero,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: Ink(
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Color(0xFF7A2C91), Color(0xFF1C2A6D)],
//                         begin: Alignment.centerLeft,
//                         end: Alignment.centerRight,
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Container(
//                       alignment: Alignment.center,
//                       child: const Text(
//                         'Submit',
//                         style: TextStyle(fontSize: 14, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimesheetEntryScreen extends StatefulWidget {
  final String taskTitle;

  TimesheetEntryScreen({required this.taskTitle});

  @override
  _TimesheetEntryScreenState createState() => _TimesheetEntryScreenState();
}

class _TimesheetEntryScreenState extends State<TimesheetEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  String description = '';
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  DateTime? startDate;
  DateTime? endDate;
  String activity = 'Productive';

  Future<void> _pickTime(Function(TimeOfDay) onTimePicked) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) onTimePicked(time);
  }

  Future<void> _pickStartDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) setState(() => startDate = picked);
  }

  Future<void> _pickEndDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: endDate ?? (startDate ?? now),
      firstDate: startDate ?? DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) setState(() => endDate = picked);
  }

  void _submit() {
    if (_formKey.currentState!.validate() &&
        startTime != null &&
        endTime != null &&
        startDate != null &&
        endDate != null) {
      _formKey.currentState!.save();

      // Submit logic
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Time Entry Submitted")));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all fields")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Add Time Entry",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: Color(0xFF7A2C91),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Task: ${widget.taskTitle}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextFormField(
              maxLines: 5,
              minLines: 3,
              decoration: InputDecoration(
                hintText: 'Enter description...',
                contentPadding: const EdgeInsets.all(14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSaved: (val) => description = val ?? '',
              validator: (val) =>
                  val == null || val.isEmpty ? 'Enter a description' : null,
            ),
            const SizedBox(height: 20),
            const Text(
              "Date Range",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickStartDate,
                    icon: Icon(Icons.calendar_today),
                    label: Text(
                      startDate == null
                          ? 'Start Date'
                          : DateFormat('dd-MM-yyyy').format(startDate!),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickEndDate,
                    icon: Icon(Icons.calendar_today),
                    label: Text(
                      endDate == null
                          ? 'End Date'
                          : DateFormat('dd-MM-yyyy').format(endDate!),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text("Time", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        _pickTime((time) => setState(() => startTime = time)),
                    icon: Icon(Icons.access_time),
                    label: Text(
                      startTime == null
                          ? "Start Time"
                          : startTime!.format(context),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        _pickTime((time) => setState(() => endTime = time)),
                    icon: Icon(Icons.access_time),
                    label: Text(
                      endTime == null ? "End Time" : endTime!.format(context),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Activity Type",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: activity,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: ['Productive', 'Unproductive'].map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (val) => setState(() => activity = val!),
            ),

            const SizedBox(height: 30),
            Center(
              child: SizedBox(
                width: 120,
                height: 45,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7A2C91), Color(0xFF1C2A6D)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child: const Text(
                        'Submit',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
