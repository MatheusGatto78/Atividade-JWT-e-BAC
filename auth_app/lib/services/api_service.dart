import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/auth_response.dart';
import '../models/api_response.dart';
import '../models/course.dart';
import 'token_service.dart';

class ApiService {
  static const String baseUrl = 'https://api.devthigas.shop';

  static Map<String, String> get headers => {
        'Content-Type': 'application/json',
      };

  static Future<Map<String, String>> get headersWithAuth async {
    final token = await TokenService.getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // Login
  static Future<ApiResponse<AuthResponse>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: headers,
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final authResponse = AuthResponse.fromJson(data);
        return ApiResponse.success(authResponse);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Erro no login');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }

  // Obter dados do usuário autenticado
  static Future<ApiResponse<User>> getMe() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/me'),
        headers: await headersWithAuth,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final user = User.fromJson(data);
        return ApiResponse.success(user);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Token inválido');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }

  // Listar usuários (apenas ADMIN)
  static Future<ApiResponse<List<User>>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users'),
        headers: await headersWithAuth,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final users = data.map((json) => User.fromJson(json)).toList();
        return ApiResponse.success(users);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Erro ao buscar usuários');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }

  // Criar usuário (apenas ADMIN)
  static Future<ApiResponse<User>> createUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users'),
        headers: await headersWithAuth,
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'role': role,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final user = User.fromJson(data);
        return ApiResponse.success(user);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Erro ao criar usuário');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }

  // Listar cursos
  static Future<ApiResponse<List<Course>>> getCourses() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/courses'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final courses = data.map((json) => Course.fromJson(json)).toList();
        return ApiResponse.success(courses);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Erro ao buscar cursos');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }

  // Criar curso
  static Future<ApiResponse<Course>> createCourse({
    required String name,
    required String desc,
    required double price,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/courses'),
        headers: await headersWithAuth,
        body: jsonEncode({
          'name': name,
          'desc': desc,
          'price': price,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final course = Course.fromJson(data);
        return ApiResponse.success(course);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Erro ao criar curso');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }

  // Rota protegida para ADMIN
  static Future<ApiResponse<String>> getAdminData() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin'),
        headers: await headersWithAuth,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ApiResponse.success(data['message'] ?? 'Dados do admin');
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.error(errorData['message'] ?? 'Acesso negado');
      }
    } catch (e) {
      return ApiResponse.error('Erro de conexão: $e');
    }
  }
}