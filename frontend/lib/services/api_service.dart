// lib/services/api_service.dart
// Serviço centralizado para comunicação com Firebase Functions

import 'dart:convert';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Configurar para emulador local (desenvolvimento)
  void useEmulator() {
    _functions.useFunctionsEmulator('localhost', 5001);
  }

  // ============================================
  // Método auxiliar para chamar Functions
  // ============================================
  Future<Map<String, dynamic>> _callFunction({
    required String method,
    required String path,
    Map<String, dynamic>? body,
  }) async {
    try {
      // Pega token de autenticação
      String? token;
      final user = _auth.currentUser;
      if (user != null) {
        token = await user.getIdToken();
      }

      // Chama a function
      final callable = _functions.httpsCallable('api');
      final result = await callable.call({
        'method': method,
        'path': path,
        if (body != null) 'body': body,
        'headers': {
          if (token != null) 'Authorization': 'Bearer $token',
        }
      });

      return result.data as Map<String, dynamic>;
    } catch (e) {
      print('Erro na requisição: $e');
      rethrow;
    }
  }

  // ============================================
  // AUTENTICAÇÃO
  // ============================================
  Future<Map<String, dynamic>> login(String username, String password) async {
    return await _callFunction(
      method: 'POST',
      path: '/api/login',
      body: {
        'username': username,
        'password': password,
      },
    );
  }

  // ============================================
  // FAMÍLIAS
  // ============================================
  
  /// Criar família completa (com membros, endereço, etc)
  Future<Map<String, dynamic>> criarFamiliaCompleta(
      Map<String, dynamic> dadosCompletos) async {
    return await _callFunction(
      method: 'POST',
      path: '/api/familia-completa',
      body: dadosCompletos,
    );
  }

  /// Listar todas famílias
  Future<Map<String, dynamic>> listarFamilias() async {
    return await _callFunction(
      method: 'GET',
      path: '/api/familias',
    );
  }

  /// Buscar família específica por ID
  Future<Map<String, dynamic>> buscarFamilia(int id) async {
    return await _callFunction(
      method: 'GET',
      path: '/api/familia/$id',
    );
  }

  /// Atualizar família
  Future<Map<String, dynamic>> atualizarFamilia(
      int id, Map<String, dynamic> dados) async {
    return await _callFunction(
      method: 'PUT',
      path: '/api/familia/$id',
      body: dados,
    );
  }

  /// Deletar família
  Future<Map<String, dynamic>> deletarFamilia(int id) async {
    return await _callFunction(
      method: 'DELETE',
      path: '/api/familia/$id',
    );
  }

  // ============================================
  // CRUD GENÉRICO (Tabelas individuais)
  // ============================================

  /// Listar registros de uma tabela
  Future<Map<String, dynamic>> listarDados(String tableName) async {
    return await _callFunction(
      method: 'GET',
      path: '/api/dados/$tableName',
    );
  }

  /// Buscar registro específico
  Future<Map<String, dynamic>> buscarDado(String tableName, int id) async {
    return await _callFunction(
      method: 'GET',
      path: '/api/dados/$tableName?id=$id',
    );
  }

  /// Criar novo registro
  Future<Map<String, dynamic>> criarDado(
      String tableName, Map<String, dynamic> dados) async {
    return await _callFunction(
      method: 'POST',
      path: '/api/dados/$tableName',
      body: dados,
    );
  }

  /// Atualizar registro
  Future<Map<String, dynamic>> atualizarDado(
      String tableName, int id, Map<String, dynamic> dados) async {
    return await _callFunction(
      method: 'PUT',
      path: '/api/dados/$tableName/$id',
      body: dados,
    );
  }

  /// Deletar registro
  Future<Map<String, dynamic>> deletarDado(String tableName, int id) async {
    return await _callFunction(
      method: 'DELETE',
      path: '/api/dados/$tableName/$id',
    );
  }

  // ============================================
  // MEMBROS
  // ============================================

  Future<Map<String, dynamic>> listarMembros() async {
    return await listarDados('Membro');
  }

  Future<Map<String, dynamic>> buscarMembro(int id) async {
    return await buscarDado('Membro', id);
  }

  Future<Map<String, dynamic>> criarMembro(Map<String, dynamic> dados) async {
    return await criarDado('Membro', dados);
  }

  Future<Map<String, dynamic>> atualizarMembro(
      int id, Map<String, dynamic> dados) async {
    return await atualizarDado('Membro', id, dados);
  }

  Future<Map<String, dynamic>> deletarMembro(int id) async {
    return await deletarDado('Membro', id);
  }

  // ============================================
  // ÁREAS
  // ============================================

  Future<Map<String, dynamic>> listarAreas() async {
    return await listarDados('Area');
  }

  Future<Map<String, dynamic>> buscarArea(int id) async {
    return await buscarDado('Area', id);
  }

  Future<Map<String, dynamic>> criarArea(Map<String, dynamic> dados) async {
    return await criarDado('Area', dados);
  }

  // ============================================
  // MONITORES
  // ============================================

  Future<Map<String, dynamic>> listarMonitores() async {
    return await listarDados('Monitor');
  }

  Future<Map<String, dynamic>> buscarMonitor(int id) async {
    return await buscarDado('Monitor', id);
  }

  Future<Map<String, dynamic>> criarMonitor(Map<String, dynamic> dados) async {
    return await criarDado('Monitor', dados);
  }

  // ============================================
  // HEALTH CHECK
  // ============================================

  Future<Map<String, dynamic>> healthCheck() async {
    return await _callFunction(
      method: 'GET',
      path: '/health',
    );
  }
}
