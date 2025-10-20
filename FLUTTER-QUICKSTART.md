# 🚀 GUIA DE INÍCIO RÁPIDO - FLUTTER

## ✅ **PROJETO FLUTTER CONFIGURADO!**

### 📁 **O que foi criado:**

```
frontend/
├── lib/
│   ├── main.dart                     # ✅ Entry point
│   ├── models/
│   │   └── familia_model.dart        # ✅ Modelo de dados
│   ├── screens/
│   │   ├── home_screen.dart          # ✅ Tela principal
│   │   └── familias_list_screen.dart # ✅ Lista de famílias
│   └── services/
│       ├── api_service.dart          # ✅ API completa
│       └── firebase_service.dart     # ✅ Config Firebase
├── pubspec.yaml                      # ✅ Dependências
└── README.md                         # ✅ Documentação
```

---

## 🎯 **Próximos 5 Passos (15 minutos)**

### **1. Instalar Flutter** (5 min - se ainda não tem)

```powershell
# Verificar se já tem Flutter instalado
flutter doctor

# Se não tiver, baixar de: https://docs.flutter.dev/get-started/install
# Extrair e adicionar ao PATH
```

### **2. Criar Projeto Firebase** (3 min)

```powershell
# Ir para: https://console.firebase.google.com
# Clicar em "Adicionar projeto"
# Nome: cepas-app-firebase
# Ativar Google Analytics (opcional)
```

### **3. Configurar Firebase no Flutter** (5 min)

#### **Opção A: FlutterFire CLI (Recomendada)**

```powershell
# Instalar FlutterFire CLI
dart pub global activate flutterfire_cli

# Configurar Firebase automaticamente
cd frontend
flutterfire configure
# Selecionar projeto: cepas-app-firebase
# Selecionar plataformas: Android, iOS, Web
```

#### **Opção B: Manual**

**Android:**
1. No Firebase Console → Configurações do projeto → Adicionar app Android
2. Package name: `com.cepas.mobile`
3. Baixar `google-services.json`
4. Copiar para: `frontend/android/app/google-services.json`

**iOS (se usar):**
1. No Firebase Console → Adicionar app iOS
2. Bundle ID: `com.cepas.mobile`
3. Baixar `GoogleService-Info.plist`
4. Copiar para: `frontend/ios/Runner/GoogleService-Info.plist`

### **4. Atualizar Credenciais** (2 min)

Editar `frontend/lib/services/firebase_service.dart`:

```dart
// Linha 17-25
const FirebaseOptions(
  apiKey: 'AIza...', // ← Copiar do Firebase Console
  authDomain: 'cepas-app-firebase.firebaseapp.com',
  projectId: 'cepas-app-firebase',
  storageBucket: 'cepas-app-firebase.appspot.com',
  messagingSenderId: '123456789',
  appId: '1:123456789:web:abc123',
),
```

**Onde encontrar:**
- Firebase Console → ⚙️ Configurações → Seus aplicativos → Config

### **5. Executar App** (2 min)

```powershell
cd frontend

# Instalar dependências
flutter pub get

# Executar (conectar celular ou iniciar emulador)
flutter run
```

---

## 🔥 **Testar com Firebase Emulator (Opcional)**

### **Terminal 1: Functions**
```powershell
cd functions
npm run serve
# Rodando em http://localhost:5001
```

### **Terminal 2: App**
```powershell
cd frontend

# Descomentar linha 12 em lib/main.dart:
# FirebaseService.useEmulator();

flutter run
```

---

## 📱 **Funcionalidades Prontas**

### **Tela Home (HomeScreen)**
- ✅ Teste de conexão com backend
- ✅ Teste de listagem de famílias
- ✅ Navegação para lista completa
- ✅ Logout

### **Tela de Famílias (FamiliasListScreen)**
- ✅ Lista todas famílias do Oracle
- ✅ Pull-to-refresh
- ✅ Exibe informações completas
- ✅ Navegação para detalhes (placeholder)

### **API Service (ApiService)**
- ✅ Todos endpoints do backend
- ✅ Autenticação Firebase automática
- ✅ Tratamento de erros

---

## 🎨 **Preview do App**

### **Home Screen:**
```
┌─────────────────────────┐
│   🏠 CEPAS Mobile       │
├─────────────────────────┤
│                         │
│      [Logo Verde]       │
│                         │
│    CEPAS Mobile         │
│ Firebase + Oracle       │
│                         │
│ Status: ✅ Conectado    │
│                         │
│ [🔌 Testar Conexão]    │
│ [👥 Testar Famílias]   │
│ [📋 Ver Famílias]      │
│                         │
└─────────────────────────┘
```

### **Lista de Famílias:**
```
┌─────────────────────────┐
│ 👨‍👩‍👧‍👦 Famílias CEPAS   │
├─────────────────────────┤
│ 5 família(s) cadastradas│
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ Família Silva   #1  │ │
│ │ ─────────────────── │ │
│ │ 👤 João Silva       │ │
│ │ 👨‍👩‍👧 4 membros       │ │
│ │ 📍 Rua A, 123       │ │
│ │ 📞 (11) 99999-9999  │ │
│ │ ─────────────────── │ │
│ │ 🎯 Ativo | 20/01/25│ │
│ └─────────────────────┘ │
│                         │
│        [+ Nova]         │
└─────────────────────────┘
```

---

## 🛠️ **Comandos Úteis Flutter**

```powershell
# Ver devices disponíveis
flutter devices

# Executar em device específico
flutter run -d <device-id>

# Hot reload (durante execução)
# Pressionar 'r' no terminal

# Hot restart (durante execução)
# Pressionar 'R' no terminal

# Limpar build
flutter clean

# Analisar código
flutter analyze

# Build Android APK
flutter build apk --release

# Ver logs
flutter logs
```

---

## 📊 **Estrutura vs React Native**

| Flutter | React Native (anterior) |
|---------|------------------------|
| `lib/main.dart` | `App.js` |
| `pubspec.yaml` | `package.json` |
| `flutter pub get` | `npm install` |
| `flutter run` | `npm start` |
| `StatefulWidget` | `useState()` |
| `async/await` | `async/await` |

---

## 🔧 **Troubleshooting**

### **Erro: Flutter not found**
```powershell
# Adicionar Flutter ao PATH
# Windows: Variáveis de Ambiente → Path → Adicionar caminho\flutter\bin
```

### **Erro: Firebase not initialized**
```powershell
# Verificar se configurou Firebase corretamente
flutterfire configure

# Ou verificar google-services.json
```

### **Erro: No connected devices**
```powershell
# Android: Ativar depuração USB no celular
# Ou iniciar emulador Android Studio

# Ver devices
flutter devices
```

### **Erro: Gradle build failed**
```powershell
cd android
./gradlew clean
cd ..
flutter pub get
flutter run
```

---

## 📚 **Recursos**

- **Flutter Docs**: https://docs.flutter.dev
- **Firebase Flutter**: https://firebase.google.com/docs/flutter
- **Dart Packages**: https://pub.dev
- **Flutter Community**: https://flutter.dev/community

---

## 🎯 **Próximas Features**

Criar conforme necessário:

1. **Login Screen** - Autenticação com email/senha
2. **Familia Form Screen** - Cadastro de família completa
3. **Familia Detail Screen** - Detalhes e edição
4. **Splash Screen** - Tela inicial com loading
5. **Profile Screen** - Dados do usuário
6. **Settings Screen** - Configurações do app

---

## ✅ **Checklist de Deploy**

- [ ] Configurar Firebase Project
- [ ] Adicionar google-services.json (Android)
- [ ] Atualizar firebase_options.dart
- [ ] Deploy Firebase Functions
- [ ] Testar localmente
- [ ] Build APK/AAB
- [ ] Upload Google Play Console

---

**Projeto Flutter criado em**: 20/01/2025  
**Status**: ✅ Pronto para desenvolvimento  
**Próximo passo**: Executar `flutter pub get` e `flutter run`

---

## 🚀 **Comando Único para Começar**

```powershell
cd frontend
flutter pub get
flutter run
```

**Tempo total: ~15 minutos** ⚡
