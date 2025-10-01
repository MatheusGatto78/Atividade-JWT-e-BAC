import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../services/token_service.dart';

enum AuthState { loading, authenticated, unauthenticated }

class AuthProvider with ChangeNotifier {
  AuthState _state = AuthState.loading;
  User? _user;
  String _errorMessage = '';

  AuthState get state => _state;
  User? get user => _user;
  String get errorMessage => _errorMessage;
  bool get isAuthenticated => _state == AuthState.authenticated;
  bool get isLoading => _state == AuthState.loading;

  // Inicializar - verificar se existe token e validar
  Future<void> initializeAuth() async {
    _state = AuthState.loading;
    notifyListeners();

    try {
      final hasToken = await TokenService.hasToken();
      if (hasToken) {
        await _validateToken();
      } else {
        _state = AuthState.unauthenticated;
        notifyListeners();
      }
    } catch (e) {
      _state = AuthState.unauthenticated;
      _errorMessage = 'Erro na inicialização: $e';
      notifyListeners();
    }
  }

  // Validar token usando a rota /me
  Future<void> _validateToken() async {
    final response = await ApiService.getMe();
    
    if (response.success && response.data != null) {
      _user = response.data;
      _state = AuthState.authenticated;
      _errorMessage = '';
    } else {
      await TokenService.removeToken();
      _user = null;
      _state = AuthState.unauthenticated;
      _errorMessage = response.message;
    }
    notifyListeners();
  }

  // Fazer login
  Future<bool> login(String email, String password) async {
    _state = AuthState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await ApiService.login(email, password);
      
      if (response.success && response.data != null) {
        // Salvar token
        await TokenService.saveToken(response.data!.token);
        
        // Buscar dados do usuário
        await _validateToken();
        return true;
      } else {
        _state = AuthState.unauthenticated;
        _errorMessage = response.message;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _state = AuthState.unauthenticated;
      _errorMessage = 'Erro no login: $e';
      notifyListeners();
      return false;
    }
  }

  // Fazer logout
  Future<void> logout() async {
    await TokenService.removeToken();
    _user = null;
    _state = AuthState.unauthenticated;
    _errorMessage = '';
    notifyListeners();
  }

  // Limpar mensagem de erro
  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}