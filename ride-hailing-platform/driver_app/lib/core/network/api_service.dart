import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://localhost:8080/api'));
  Future<Response> login(String email, String password) => _dio.post('/auth/login', data: {'email': email, 'password': password});
  Future<Response> updateAvailability(bool online, String token) => _dio.put('/drivers/me/availability', data: {'online': online}, options: Options(headers: {'Authorization': 'Bearer $token'}));
}
