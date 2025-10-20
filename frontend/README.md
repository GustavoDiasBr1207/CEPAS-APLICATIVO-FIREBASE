# 📱 CEPAS Mobile - Flutter

Aplicativo mobile Flutter para o sistema CEPAS, conectado com Firebase Functions e Oracle Database.

## 🚀 Tecnologias

- **Flutter** 3.0+
- **Firebase** (Auth, Functions)
- **Oracle Database** (via Firebase Functions)
- **Provider** (State Management)

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                    # Entry point
├── models/                      # Modelos de dados
│   └── familia_model.dart
├── screens/                     # Telas
│   ├── home_screen.dart
│   └── familias_list_screen.dart
├── services/                    # Serviços
│   ├── api_service.dart         # Comunicação com Firebase Functions
│   └── firebase_service.dart    # Configuração Firebase
└── widgets/                     # Widgets reutilizáveis
```

## ⚙️ Configuração

### 1. Instalar Flutter

```bash
# Verificar instalação
flutter doctor
```

### 2. Instalar Dependências

```bash
cd frontend
flutter pub get
```

### 3. Configurar Firebase

#### Android

1. Baixar `google-services.json` do Firebase Console
2. Colocar em: `android/app/google-services.json`

#### iOS

1. Baixar `GoogleService-Info.plist` do Firebase Console
2. Colocar em: `ios/Runner/GoogleService-Info.plist`

### 4. Atualizar Credenciais Firebase

Editar `lib/services/firebase_service.dart`:

```dart
const FirebaseOptions(
  apiKey: 'SUA_API_KEY',
  authDomain: 'seu-projeto.firebaseapp.com',
  projectId: 'seu-projeto-id',
  // ...
);
```

## 🏃 Executar

### Modo Desenvolvimento (Local)

```bash
# Android
flutter run

# iOS (requer Mac)
flutter run

# Web (debug)
flutter run -d chrome
```

### Usar Emulador Firebase Local

Descomentar em `lib/main.dart`:

```dart
FirebaseService.useEmulator();
```

E iniciar emulador:

```bash
cd ../functions
npm run serve
```

## 📦 Build

### Android

```bash
# Debug APK
flutter build apk

# Release APK
flutter build apk --release

# App Bundle (Google Play)
flutter build appbundle --release
```

### iOS

```bash
# Requer Mac
flutter build ios --release
```

## 🔧 Comandos Úteis

```bash
# Limpar build
flutter clean

# Reinstalar dependências
flutter pub get

# Analisar código
flutter analyze

# Formatar código
flutter format .

# Ver devices conectados
flutter devices

# Ver logs
flutter logs
```

## 📡 API Endpoints

Todos disponíveis via `ApiService`:

```dart
// Familias
await apiService.listarFamilias();
await apiService.buscarFamilia(id);
await apiService.criarFamiliaCompleta(dados);
await apiService.atualizarFamilia(id, dados);
await apiService.deletarFamilia(id);

// CRUD Genérico
await apiService.listarDados('Membro');
await apiService.criarDado('Membro', dados);
```

## 🎨 Temas e Cores

- **Cor Principal**: Verde (`Colors.green`)
- **Material 3**: Habilitado
- **Modo Escuro**: Não implementado (próxima versão)

## 📚 Próximos Passos

- [ ] Tela de cadastro de família
- [ ] Tela de detalhes da família
- [ ] Tela de edição
- [ ] Login com email/senha
- [ ] Upload de fotos
- [ ] Notificações push
- [ ] Modo offline

## 🐛 Troubleshooting

### Erro: Firebase not initialized

```bash
# Verificar se google-services.json está correto
# Recompilar
flutter clean
flutter pub get
flutter run
```

### Erro: Cloud Functions não responde

```bash
# Verificar se functions estão deployadas
firebase deploy --only functions

# Ou se emulator está rodando
cd functions
npm run serve
```

### Erro: CORS

```bash
# Já configurado em functions/index.js
# Se persistir, verificar configuração Firebase Functions
```

## 📄 Licença

Projeto CEPAS - 2025
