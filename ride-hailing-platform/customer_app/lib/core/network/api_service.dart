import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://localhost:8080/api'));

  Future<Response> login(String email, String password) => _dio.post('/auth/login', data: {'email': email, 'password': password});
  Future<Response> bookRide(Map<String, dynamic> payload, String token) => _dio.post('/rides', data: payload, options: Options(headers: {'Authorization': 'Bearer $token'}));
}
