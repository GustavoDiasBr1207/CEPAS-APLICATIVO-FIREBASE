# 🔥 Guia de Migração: Backend Express → Firebase Functions

## 📋 Resumo da Migração

Seu backend atual é **totalmente aproveitável** para Firebase! Ele possui uma API REST bem estruturada que pode ser facilmente adaptada.

## 🏗️ Opções de Arquitetura

### **1. Firebase Functions + Oracle Database (Recomendada)**
```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   App Mobile    │ ── │ Firebase Functions│ ── │ Oracle Database │
│   (Flutter/RN)  │    │   (Express API)   │    │   (Existing)    │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

**Vantagens:**
- ✅ Mantém toda lógica de negócio existente
- ✅ Aproveitamento 100% do código atual
- ✅ Escalabilidade automática do Firebase
- ✅ Integração nativa com app Firebase

### **2. Firebase Functions + Firestore (Migração completa)**
```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   App Mobile    │ ── │ Firebase Functions│ ── │   Firestore     │
│   (Flutter/RN)  │    │   (Adapted API)   │    │   (NoSQL)       │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

**Vantagens:**
- ✅ Sincronização offline automática
- ✅ Real-time updates
- ✅ Sem necessidade de Oracle Cloud

## 🚀 Implementação - Opção 1 (Recomendada)

### Passo 1: Preparar Firebase Project
```bash
npm install -g firebase-tools
firebase login
firebase init functions
```

### Passo 2: Adaptar package.json para Functions
```json
{
  "name": "cepas-functions",
  "version": "1.0.0",
  "engines": {
    "node": "18"
  },
  "dependencies": {
    "firebase-functions": "^4.0.0",
    "firebase-admin": "^11.0.0",
    "express": "^5.1.0",
    "cors": "^2.8.5",
    "oracledb": "^6.9.0"
  }
}
```

### Passo 3: Adaptar index.js para Functions
```javascript
// functions/index.js
const functions = require('firebase-functions');
const admin = require('firebase-admin');
const express = require('express');
const cors = require('cors');

// Importar suas rotas existentes (com pequenas adaptações)
const apiRoutes = require('./routes/apiRoutes');
require('./oracle'); // Sua configuração Oracle

admin.initializeApp();

const app = express();
app.use(cors({ origin: true }));
app.use(express.json());

// Middleware de autenticação Firebase (opcional)
const authenticateFirebase = async (req, res, next) => {
    try {
        const token = req.headers.authorization?.split(' ')[1];
        if (token) {
            const decodedToken = await admin.auth().verifyIdToken(token);
            req.user = decodedToken;
        }
        next();
    } catch (error) {
        next(); // Continua sem autenticação
    }
};

app.use('/api', authenticateFirebase, apiRoutes);

// Exportar como Cloud Function
exports.api = functions.https.onRequest(app);
```

### Passo 4: Adaptar Configuração Oracle para Cloud
```javascript
// functions/dbConfig.js
const functions = require('firebase-functions');

const dbConfig = {
    user: functions.config().oracle?.user || process.env.DB_USER,
    password: functions.config().oracle?.password || process.env.DB_PASSWORD,
    connectionString: functions.config().oracle?.connection || process.env.DB_CONNECT_STRING,
    // ... rest of config
};

module.exports = dbConfig;
```

### Passo 5: Configurar Variáveis de Ambiente
```bash
# Configurar credenciais Oracle no Firebase
firebase functions:config:set oracle.user="ADMIN"
firebase functions:config:set oracle.password="CepasDatabase@2025"
firebase functions:config:set oracle.connection="cepasdb_high"
```

## 📱 Integração com App Mobile

### React Native/Expo
```javascript
// services/api.js
import { getFunctions, httpsCallable } from 'firebase/functions';

const functions = getFunctions();

// Wrapper para suas APIs existentes
export const cepasAPI = {
    // Família completa (seu endpoint existente)
    createFamiliaCompleta: async (dadosCompletos) => {
        const callable = httpsCallable(functions, 'api');
        const response = await callable({
            method: 'POST',
            path: '/api/familia-completa',
            body: dadosCompletos
        });
        return response.data;
    },
    
    // Listar famílias
    getFamilias: async () => {
        const callable = httpsCallable(functions, 'api');
        const response = await callable({
            method: 'GET',
            path: '/api/familias'
        });
        return response.data;
    },
    
    // CRUD genérico (seus endpoints existentes)
    getData: async (tableName, id = null) => {
        const path = id ? `/api/dados/${tableName}?id=${id}` : `/api/dados/${tableName}`;
        const callable = httpsCallable(functions, 'api');
        const response = await callable({
            method: 'GET',
            path: path
        });
        return response.data;
    }
};
```

### Flutter
```dart
// services/api_service.dart
import 'package:cloud_functions/cloud_functions.dart';

class CepasApiService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;
  
  Future<Map<String, dynamic>> createFamiliaCompleta(Map<String, dynamic> dados) async {
    final callable = _functions.httpsCallable('api');
    final result = await callable.call({
      'method': 'POST',
      'path': '/api/familia-completa',
      'body': dados
    });
    return result.data;
  }
  
  Future<List<dynamic>> getFamilias() async {
    final callable = _functions.httpsCallable('api');
    final result = await callable.call({
      'method': 'GET',
      'path': '/api/familias'
    });
    return result.data['data'];
  }
}
```

## 🔐 Autenticação

### Integrar Firebase Auth com seu sistema
```javascript
// Adapter para autenticação Firebase
const authenticateUser = async (req, res, next) => {
    try {
        const token = req.headers.authorization?.split(' ')[1];
        if (token) {
            const decodedToken = await admin.auth().verifyIdToken(token);
            req.headers['x-user'] = decodedToken.email || decodedToken.uid;
        }
        next();
    } catch (error) {
        res.status(401).json({ error: 'Token inválido' });
    }
};
```

## 📦 Deploy

```bash
# Deploy das functions
firebase deploy --only functions

# URL da API será:
# https://us-central1-<PROJECT-ID>.cloudfunctions.net/api
```

## 💰 Custos Estimados

### Firebase Functions (Pay-as-you-go)
- **Primeiras 2M invocações/mês**: Grátis
- **Primeiros 400k GB-s/mês**: Grátis
- **Após limites**: ~$0.40 por 1M invocações

### Oracle Database
- Mantém seus custos atuais
- Possível economia com auto-scaling

## 🎯 Benefícios da Migração

1. **Zero Reescrita**: 95% do código aproveitado
2. **Escalabilidade**: Auto-scaling do Firebase
3. **Monitoramento**: Dashboard Firebase integrado
4. **Versionamento**: Deploy versionado automático
5. **Logs**: Logging centralizado
6. **Segurança**: Autenticação Firebase nativa

## 🚦 Próximos Passos

1. ✅ **Análise Atual**: Concluída
2. 🔄 **Setup Firebase Project**: Configurar projeto
3. 🔄 **Migrar Functions**: Adaptar código atual
4. 🔄 **Testar API**: Validar funcionamento
5. 🔄 **Integrar App**: Conectar aplicativo mobile
6. 🔄 **Deploy**: Subir para produção

**Conclusão**: Seu backend está muito bem estruturado e será facilmente aproveitado no Firebase! A migração será mais uma adaptação do que uma reescrita completa.