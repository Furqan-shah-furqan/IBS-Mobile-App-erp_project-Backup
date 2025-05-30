import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class ClockInApi {
  static const String _baseUrl = 'https://ibs-api-staging.smartebs.net/api/v1';

  static Future<bool> clockIn() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');
    final companyId = prefs.getInt('company_id');
    final userId = prefs.getInt('user_id');
    final employeeShiftId = prefs.getInt('employee_shift_id');
    final addedBy = prefs.getInt('added_by');
    final workingFrom = prefs.getString('working_from') ?? 'home';
    final locationId = prefs.getInt('location_id') ?? 0;

    print('--- Clock In Debug ---');
    print('Token: $token');
    print('Company ID: $companyId');
    print('User ID: $userId');
    print('Shift ID: $employeeShiftId');
    print('Added By: $addedBy');
    print('Location ID: $locationId');
    print('Working From: $workingFrom');

    // Basic validation
    if (token == null ||
        token.isEmpty ||
        companyId == null ||
        companyId == 0 ||
        userId == null ||
        userId == 0 ||
        employeeShiftId == null ||
        employeeShiftId == 0 ||
        addedBy == null) {
      print('Missing required login data.');
      return false;
    }

    final now = DateFormat('yyyy-MM-ddTHH:mm:ss').format(DateTime.now());

    final body = {
      "company_id": companyId,
      "clock_in_time": now,
      "clock_in_ip": "0.0.0.0", // Placeholder; replace with real IP if needed
      "employee_shift_id": employeeShiftId,
      "user_id": userId,
      "added_by": addedBy,
      "working_from": workingFrom,
      "location_id": locationId,
    };

    final url = Uri.parse('$_baseUrl/attendance/clockInTime');

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
          'company-id': companyId.toString(),
        },
        body: jsonEncode(body),
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      return response.statusCode == 200;
    } catch (e) {
      print('Clock in error: $e');
      return false;
    }
  }
}
