# 🔧 Troubleshooting - CEPAS App

Soluções para problemas comuns durante setup e desenvolvimento.

---

## 🚨 **Problemas Comuns e Soluções**

---

### **1. Firebase Functions**

#### ❌ **Erro: "Failed to load Firebase Functions"**

**Sintomas:**
```
Error: Failed to fetch. Network request failed
```

**Causas possíveis:**
1. Functions não deployadas
2. URL incorreta
3. CORS bloqueado

**Solução:**
```bash
# 1. Verifique se Functions estão deployadas
firebase functions:list

# 2. Deploy novamente
cd functions
firebase deploy --only functions

# 3. Teste URL manualmente
curl https://YOUR-PROJECT.cloudfunctions.net/api/health

# 4. Verifique CORS no backend
# backend/server.js deve ter:
app.use(cors({
  origin: '*',
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS']
}));
```

---

#### ❌ **Erro: "Function execution took too long"**

**Sintomas:**
```
Error: Function execution took 60000ms, limit is 60000ms
```

**Solução:**
```javascript
// functions/index.js - Aumentar timeout
exports.api = functions
  .runWith({
    timeoutSeconds: 540,  // 9 minutos
    memory: '2GB'
  })
  .https.onRequest(app);
```

---

#### ❌ **Erro: "ECONNREFUSED Oracle"**

**Sintomas:**
```
Error: ORA-12154: TNS:could not resolve the connect identifier specified
```

**Solução:**
```bash
# 1. Verifique credenciais Oracle
firebase functions:config:get

# 2. Configure novamente
firebase functions:config:set \
  oracle.user="YOUR_USER" \
  oracle.password="YOUR_PASSWORD" \
  oracle.connectionString="YOUR_CONNECTION_STRING"

# 3. Verifique wallet na pasta functions/wallet/
ls functions/wallet/
# Deve conter: cwallet.sso, ewallet.p12, tnsnames.ora, sqlnet.ora

# 4. Deploy
firebase deploy --only functions
```

---

### **2. Flutter App**

#### ❌ **Erro: "No Firebase App '[DEFAULT]' has been created"**

**Sintomas:**
```dart
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: 
[core/no-app] No Firebase App '[DEFAULT]' has been created
```

**Solução:**
```bash
# 1. Configure Firebase no Flutter
flutterfire configure

# 2. Escolha o projeto existente no console
# 3. Selecione plataformas (Android, iOS, Web)

# 4. Verifique se firebase_options.dart foi criado
ls lib/firebase_options.dart

# 5. Certifique-se que main.dart inicializa Firebase
# main.dart deve ter:
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

---

#### ❌ **Erro: "Failed to fetch credentials"**

**Sintomas:**
```
Error: Cannot find module 'firebase_service.dart'
```

**Solução:**
```dart
// 1. Crie firebase_service.dart com suas credenciais
// lib/services/firebase_service.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_functions/cloud_functions.dart';

class FirebaseService {
  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'SUA_API_KEY',           // ← Substitua
        appId: 'SEU_APP_ID',             // ← Substitua
        messagingSenderId: 'SEU_ID',     // ← Substitua
        projectId: 'SEU_PROJECT_ID',     // ← Substitua
      ),
    );
  }
}
```

---

#### ❌ **Erro: "Null check operator used on a null value"**

**Sintomas:**
```dart
Null check operator used on a null value
at Familia.fromJson
```

**Solução:**
```dart
// ✅ Use operador ?? para valores padrão
factory Familia.fromJson(Map<String, dynamic> json) {
  return Familia(
    idFamilia: json['ID_FAMILIA'],  // Pode ser null
    nomeFamilia: json['NOME_FAMILIA'] ?? '',  // Default vazio
    renda: json['RENDA'] != null 
        ? double.parse(json['RENDA'].toString())  // Parse seguro
        : null,
  );
}

// ✅ Use campos nullable quando apropriado
final String? observacoes;  // Pode ser null

// ❌ EVITE:
final String observacoes;   // Obrigatório (pode crashar)
```

---

#### ❌ **Erro: "RangeError: Invalid value: Not in inclusive range"**

**Sintomas:**
```
RangeError (index): Invalid value: Not in inclusive range 0..2: 3
```

**Solução:**
```dart
// ✅ Sempre verifique se lista está vazia
if (_familias.isEmpty) {
  return Center(child: Text('Nenhuma família'));
}

// ✅ Use itemCount correto no ListView
ListView.builder(
  itemCount: _familias.length,  // ← Importante
  itemBuilder: (context, index) {
    return _buildCard(_familias[index]);
  },
);

// ❌ EVITE acessar índice sem verificar:
final familia = _familias[0];  // Crash se lista vazia
```

---

### **3. Oracle Database**

#### ❌ **Erro: "ORA-00942: table or view does not exist"**

**Sintomas:**
```
ORA-00942: table or view does not exist
```

**Solução:**
```bash
# 1. Verifique se tabelas existem
# Execute no SQL Developer ou SQLcl:
SELECT table_name FROM user_tables;

# 2. Se não existirem, execute schema
# SQLCEPAS_ORIGINAL_COMPATIVEL.sql

# 3. Verifique nome correto da tabela
# Oracle: FAMILIA (maiúsculo)
# Query: SELECT * FROM FAMILIA  (não "familia")
```

---

#### ❌ **Erro: "ORA-01036: illegal variable name/number"**

**Sintomas:**
```
ORA-01036: illegal variable name/number
```

**Solução:**
```javascript
// ✅ Use bind parameters corretos
const result = await connection.execute(
  "SELECT * FROM FAMILIA WHERE ID_FAMILIA = :id",
  { id: familiaId },  // ← Objeto com nome do bind
  { outFormat: oracledb.OUT_FORMAT_OBJECT }
);

// ❌ EVITE:
const result = await connection.execute(
  "SELECT * FROM FAMILIA WHERE ID_FAMILIA = :id",
  [familiaId],  // ← Array não funciona com :nome
);
```

---

#### ❌ **Erro: "Pool is closing or already closed"**

**Sintomas:**
```
Error: NJS-002: pool is closing or already closed
```

**Solução:**
```javascript
// backend/oracle.js - Não feche o pool prematuramente

// ✅ Mantenha pool aberto
const pool = await oracledb.createPool(dbConfig);

// ❌ EVITE fechar no meio da execução:
await pool.close();  // Só feche no shutdown
```

---

### **4. Build/Deploy**

#### ❌ **Erro: "flutter pub get failed"**

**Sintomas:**
```
Running "flutter pub get" in frontend...
Error: Could not resolve dependency
```

**Solução:**
```bash
# 1. Limpe cache
flutter clean
flutter pub cache repair

# 2. Verifique versões no pubspec.yaml
# Deve ser compatível com Flutter instalado
flutter --version

# 3. Atualize pubspec.yaml se necessário
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.24.2  # Versão estável
  cloud_functions: ^4.5.9

# 4. Tente novamente
flutter pub get
```

---

#### ❌ **Erro: "Unable to load asset"**

**Sintomas:**
```
Unable to load asset: assets/images/logo.png
```

**Solução:**
```yaml
# pubspec.yaml - Verifique seção assets
flutter:
  assets:
    - assets/images/
    - assets/icons/

# Certifique-se que pasta existe:
mkdir frontend/assets/images
```

---

#### ❌ **Erro: "Gradle build failed"**

**Sintomas:**
```
FAILURE: Build failed with an exception.
* What went wrong:
Execution failed for task ':app:processDebugResources'.
```

**Solução:**
```bash
# 1. Verifique minSdkVersion
# android/app/build.gradle
android {
    defaultConfig {
        minSdkVersion 21  # Firebase requer 21+
        targetSdkVersion 33
    }
}

# 2. Limpe build
cd android
./gradlew clean

# 3. Rebuild
cd ..
flutter build apk
```

---

### **5. Desenvolvimento Local**

#### ❌ **Erro: "Cannot connect to emulator"**

**Sintomas:**
```
Error: Failed to connect to Firebase Emulator
```

**Solução:**
```bash
# 1. Instale Firebase Emulator
firebase init emulators

# 2. Inicie emulators
firebase emulators:start

# 3. Configure Flutter para usar emulator
# lib/services/firebase_service.dart
FirebaseFunctions.instance.useFunctionsEmulator('localhost', 5001);

# 4. Teste
curl http://localhost:5001/YOUR-PROJECT/us-central1/api/health
```

---

#### ❌ **Erro: "Hot reload not working"**

**Sintomas:**
```
Hot reload não reflete mudanças no app
```

**Solução:**
```bash
# 1. Restart completo
# No terminal Flutter: pressione 'R' (restart)

# 2. Se não funcionar, pare e execute novamente
flutter run

# 3. Limpe build cache
flutter clean
flutter pub get
flutter run
```

---

### **6. Permissões e Segurança**

#### ❌ **Erro: "CORS policy blocked"**

**Sintomas:**
```
Access to fetch at 'https://...' from origin 'http://localhost' 
has been blocked by CORS policy
```

**Solução:**
```javascript
// backend/server.js
const cors = require('cors');

app.use(cors({
  origin: [
    'http://localhost:8080',
    'http://localhost:3000',
    'https://your-app.web.app'
  ],
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  credentials: true
}));
```

---

#### ❌ **Erro: "Permission denied - wallet"**

**Sintomas:**
```
Error: EACCES: permission denied, open 'backend/wallet/cwallet.sso'
```

**Solução:**
```bash
# Linux/Mac
chmod 600 backend/wallet/*
chmod 755 backend/wallet

# Windows PowerShell
icacls backend\wallet /grant:r "$env:USERNAME:(R,W)"
```

---

## 🔍 **Comandos de Diagnóstico**

### **Backend:**
```bash
# Testar servidor local
curl http://localhost:3001/api/health

# Ver logs Firebase Functions
firebase functions:log

# Verificar config
firebase functions:config:get
```

### **Flutter:**
```bash
# Ver logs detalhados
flutter run --verbose

# Verificar problemas
flutter doctor -v

# Analisar código
flutter analyze

# Listar devices
flutter devices
```

### **Oracle:**
```sql
-- Testar conexão
SELECT 1 FROM DUAL;

-- Ver tabelas
SELECT table_name FROM user_tables;

-- Ver dados
SELECT COUNT(*) FROM FAMILIA;
```

---

## 📋 **Checklist de Debugging**

Quando algo não funcionar, verifique nesta ordem:

### **1. Backend Local**
- [ ] Backend rodando? (`node server.js`)
- [ ] Oracle conectado? (teste query no SQL Developer)
- [ ] Portas corretas? (3001 para backend)
- [ ] Credenciais corretas? (`.env` configurado)

### **2. Firebase Functions**
- [ ] Functions deployadas? (`firebase functions:list`)
- [ ] Config correta? (`firebase functions:config:get`)
- [ ] Wallet copiada? (`functions/wallet/`)
- [ ] Logs sem erros? (`firebase functions:log`)

### **3. Flutter App**
- [ ] Firebase inicializado? (`flutterfire configure`)
- [ ] Dependências instaladas? (`flutter pub get`)
- [ ] Credenciais corretas? (`firebase_service.dart`)
- [ ] Device conectado? (`flutter devices`)

### **4. Conectividade**
- [ ] Internet funcionando?
- [ ] Firewall não bloqueando?
- [ ] URLs corretas no código?
- [ ] CORS configurado no backend?

---

## 🆘 **Ainda com Problemas?**

### **1. Verifique logs detalhados:**
```bash
# Flutter
flutter run --verbose 2>&1 | tee flutter.log

# Firebase Functions
firebase functions:log --limit 50

# Backend
node server.js | tee backend.log
```

### **2. Teste componentes isoladamente:**
```bash
# Teste backend direto (sem Firebase)
cd backend
npm install
node server.js

# Teste em outro terminal
curl http://localhost:3001/api/health
```

### **3. Limpe e reconstrua:**
```bash
# Flutter
flutter clean
flutter pub get
flutter run

# Firebase
cd functions
rm -rf node_modules
npm install
firebase deploy --only functions

# Backend
cd backend
rm -rf node_modules
npm install
```

### **4. Verifique versões:**
```bash
node --version      # >= 18
npm --version       # >= 9
flutter --version   # >= 3.0
firebase --version  # >= 11
```

---

## 📚 **Recursos Úteis**

- [Flutter Docs](https://docs.flutter.dev/)
- [Firebase Functions](https://firebase.google.com/docs/functions)
- [Oracle Node.js](https://oracle.github.io/node-oracledb/)
- [GitHub Issues](https://github.com/seu-projeto/issues)

---

## ✨ **Dica Final**

90% dos problemas são resolvidos com:
```bash
flutter clean && flutter pub get
firebase deploy --only functions
```

**Se persistir, abra uma issue com:**
1. Mensagem de erro completa
2. Versões instaladas (`flutter doctor -v`)
3. Logs relevantes
4. Passos para reproduzir

---

🎯 **Boa sorte no desenvolvimento!** 🚀
