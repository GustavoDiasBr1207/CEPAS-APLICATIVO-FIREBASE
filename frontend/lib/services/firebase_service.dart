// lib/services/firebase_service.dart
// Inicialização e configuração do Firebase

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';

class FirebaseService {
  static FirebaseAuth get auth => FirebaseAuth.instance;
  static FirebaseFunctions get functions => FirebaseFunctions.instance;

  /// Inicializar Firebase
  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        // ⚠️ SUBSTITUIR com suas credenciais do Firebase Console
        // Obter em: https://console.firebase.google.com/project/SEU-PROJETO/settings/general
        apiKey: 'SUA_API_KEY',
        authDomain: 'cepas-app-firebase.firebaseapp.com',
        projectId: 'cepas-app-firebase',
        storageBucket: 'cepas-app-firebase.appspot.com',
        messagingSenderId: '123456789',
        appId: '1:123456789:web:abcdef123456',
      ),
    );

    print('✅ Firebase inicializado com sucesso');
  }

  /// Configurar emulador local (desenvolvimento)
  static void useEmulator() {
    functions.useFunctionsEmulator('localhost', 5001);
    print('🔧 Usando Firebase Emulator local');
  }

  /// Login com email e senha
  static Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final credential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('✅ Login realizado: ${credential.user?.email}');
      return credential;
    } catch (e) {
      print('❌ Erro no login: $e');
      rethrow;
    }
  }

  /// Registrar novo usuário
  static Future<UserCredential> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final credential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('✅ Usuário criado: ${credential.user?.email}');
      return credential;
    } catch (e) {
      print('❌ Erro ao criar usuário: $e');
      rethrow;
    }
  }

  /// Logout
  static Future<void> signOut() async {
    await auth.signOut();
    print('✅ Logout realizado');
  }

  /// Usuário atual
  static User? get currentUser => auth.currentUser;

  /// Verificar se está logado
  static bool get isLoggedIn => auth.currentUser != null;

  /// Stream de mudanças de autenticação
  static Stream<User?> get authStateChanges => auth.authStateChanges();
}
