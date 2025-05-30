// import 'dart:convert';
// import 'package:http/http.dart' as http;



// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginStore {
//   static const String _baseUrl = 'https://ibs-api-staging.smartebs.net/api/v1';

//   static Future<String?> login({
//     required String email,
//     required String password,
//   }) async {
//     final url = Uri.parse('$_baseUrl/auth/login');

//     try {
//       final response = await http.post(
//         url,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({'email': email, 'password': password}),
//       );

//       final data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data['data'] != null) {
//         final userData = data['data'];

//         // Save important user data
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('token', userData['token'] ?? '');
//         await prefs.setInt('company_id', userData['company_id'] ?? 0);
//         await prefs.setInt('user_id', userData['user_id'] ?? 0);
//         await prefs.setInt(
//           'employee_shift_id',
//           userData['employee_shift_id'] ?? 0,
//         );
//         await prefs.setInt('added_by', userData['added_by'] ?? 0);
//         await prefs.setString('clock_in_time', userData['clock_in_time'] ?? '');
//         await prefs.setString('clock_in_ip', userData['clock_in_ip'] ?? '');
//         await prefs.setString(
//           'working_from',
//           userData['working_from'] ?? 'home',
//         );
//         await prefs.setInt('location_id', userData['location_id'] ?? 0);




//  print('Saved company_id: ${prefs.getInt('company_id')}');
//         return userData['token'];
       

//       }


      
//        else {
//         print('Login failed: ${data['message']}');
//         return null;
//       }
//     } catch (e) {
//       print('Login error: $e');
//       return null;
//     }
//   }
// }


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginStore {
  static const String _baseUrl = 'https://ibs-api-staging.smartebs.net/api/v1';

  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$_baseUrl/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['data'] != null) {
        final token = data['data']['token'];
        final user = data['data']['user'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token ?? '');
        await prefs.setInt('company_id', user['active_company_id']);
        await prefs.setInt('user_id', user['id'] ?? 0);
        await prefs.setInt('employee_shift_id', user['employee_shift_id'] ?? 0);
        await prefs.setInt('added_by', user['added_by'] ?? 0);
        await prefs.setString('clock_in_time', user['clock_in_time'] ?? '');
        await prefs.setString('clock_in_ip', user['clock_in_ip'] ?? '');
        await prefs.setString('working_from', user['working_from'] ?? 'home');
        await prefs.setInt('location_id', user['location_id'] ?? 0);

        print("Saved company_id: ${user['active_company_id']}");


        // ✅ RETURN the token
        return token;
      } else {
        print('Login failed: ${data['message']}');
        return null;
      }
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }
}
