import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthService {
  final Dio _dio = Dio();

  Future<bool?> login(String username, String password) async {
    const url = 'https://api-gmdc-lams.lgeom.com/v1/auth/login'; // Replace as needed
    try {
      final response = await _dio.post(
        url,
        data: {'email': username, 'password': password},
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );
     
     if (response.statusCode == 201 && response.data['data']['accessToken'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('accessToken', response.data['data']['accessToken']);
        return true;
      }
    } catch (e) {
      print('Login error: $e');
    }
    return null;
  }

   // For future API calls: Retrieve token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
  }

}
