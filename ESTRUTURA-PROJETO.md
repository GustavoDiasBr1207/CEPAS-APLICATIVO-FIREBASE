# 🏗️ CEPAS - Estrutura Completa do Projeto

## 📁 Estrutura de Pastas

```
CEPAS-APLICATIVO-FIREBASE/
│
├── 📱 frontend/                    # App Mobile (React Native + Expo)
│   ├── App.js                      # Entry point do app
│   ├── package.json
│   └── src/
│       ├── services/
│       │   ├── firebase.js         # Configuração Firebase SDK
│       │   └── api.js              # Serviço para chamar backend
│       ├── screens/                # Telas do app (criar conforme necessário)
│       └── components/             # Componentes reutilizáveis
│
├── 🖥️ backend/                     # Backend Express (Reutilizado)
│   ├── server.js                   # Servidor Express local
│   ├── dbConfig.js                 # ✅ ATUALIZADO para Firebase
│   ├── oracle.js                   # Funções Oracle CRUD
│   ├── package.json
│   ├── routes/
│   │   └── apiRoutes.js            # Rotas REST
│   ├── wallet/                     # Wallet Oracle Cloud
│   │   ├── cwallet.sso
│   │   ├── tnsnames.ora
│   │   └── ...
│   └── instant/                    # Oracle Instant Client
│
├── ☁️ functions/                   # Firebase Functions (NOVO)
│   ├── index.js                    # ✅ Wrapper do backend
│   ├── package.json                # ✅ Dependências Firebase
│   └── .eslintrc.js
│
├── 📄 Arquivos de Configuração
│   ├── firebase.json               # ✅ Config Firebase
│   ├── .firebaserc                 # ✅ Projeto Firebase
│   ├── .gitignore
│   └── README.md
│
└── 📚 Documentação
    └── firebase-migration-guide.md
```

---

## 🚀 Setup e Instalação

### **1. Pré-requisitos**

```bash
# Node.js 18+
node --version

# Firebase CLI
npm install -g firebase-tools

# Expo CLI (para mobile)
npm install -g expo-cli
```

### **2. Configurar Firebase Project**

```bash
# Login no Firebase
firebase login

# Criar projeto no console: https://console.firebase.google.com
# Anotar o Project ID

# Atualizar .firebaserc com seu Project ID
# Linha 3: "default": "SEU-PROJECT-ID"
```

### **3. Instalar Dependências**

```bash
# Backend (Express local - se ainda não instalou)
cd backend
npm install

# Firebase Functions
cd ../functions
npm install

# Frontend Mobile
cd ../frontend
npm install
```

### **4. Configurar Credenciais Oracle no Firebase**

```bash
# No diretório raiz do projeto
firebase functions:config:set oracle.user="ADMIN"
firebase functions:config:set oracle.password="CepasDatabase@2025"
firebase functions:config:set oracle.connection="cepasdb_high"

# Verificar
firebase functions:config:get
```

### **5. Configurar Firebase SDK no App**

Editar `frontend/src/services/firebase.js`:

```javascript
// Obter configuração em: https://console.firebase.google.com/project/SEU-PROJETO/settings/general
const firebaseConfig = {
  apiKey: "SUA_API_KEY_AQUI",
  authDomain: "seu-projeto.firebaseapp.com",
  projectId: "seu-projeto-id",
  storageBucket: "seu-projeto.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abc123"
};
```

---

## 🏃 Executando o Projeto

### **Modo Desenvolvimento (Local)**

#### **Terminal 1: Backend Express (para testar isoladamente)**
```bash
cd backend
npm start

# Servidor rodando em http://localhost:3001
# Testar: http://localhost:3001/api/ping
```

#### **Terminal 2: Firebase Emulators (para testar Functions)**
```bash
cd functions
npm run serve

# Functions rodando em http://localhost:5001
# Testar: http://localhost:5001/cepas-app-firebase/us-central1/api/health
```

#### **Terminal 3: App Mobile**
```bash
cd frontend
npm start

# Expo DevTools abrirá no navegador
# Escanear QR code com Expo Go (Android/iOS)
```

### **Modo Produção**

#### **Deploy Firebase Functions**
```bash
cd functions
firebase deploy --only functions

# ✅ URL gerada:
# https://us-central1-SEU-PROJETO.cloudfunctions.net/api
```

#### **Atualizar Frontend para Produção**

Editar `frontend/src/services/firebase.js`:
```javascript
// Remover/comentar linha do emulator
// connectFunctionsEmulator(functions, 'localhost', 5001);
```

#### **Build do App**
```bash
cd frontend

# Android
expo build:android

# iOS (requer Mac)
expo build:ios
```

---

## 📡 Endpoints Disponíveis

### **Base URL**
- **Local**: `http://localhost:5001/cepas-app-firebase/us-central1/api`
- **Produção**: `https://us-central1-SEU-PROJETO.cloudfunctions.net/api`

### **Rotas**

#### **Health Check**
```http
GET /health
```

#### **Autenticação**
```http
POST /api/login
Body: { "username": "admin", "password": "cepas2025" }
```

#### **Famílias**
```http
GET    /api/familias              # Listar todas
GET    /api/familia/:id           # Buscar específica
POST   /api/familia-completa      # Criar completa
PUT    /api/familia/:id           # Atualizar
DELETE /api/familia/:id           # Deletar
```

#### **CRUD Genérico**
```http
GET    /api/dados/:tableName           # Listar todos
GET    /api/dados/:tableName?id=X      # Buscar por ID
POST   /api/dados/:tableName           # Criar
PUT    /api/dados/:tableName/:id       # Atualizar
DELETE /api/dados/:tableName/:id       # Deletar
```

Tabelas disponíveis:
- `Monitor`
- `Area`
- `Familia`
- `Entrevista`
- `EntrevistaMonitor`
- `Endereco`
- `Membro`
- `Animal`
- `EstruturaHabitacao`
- `RecursoSaneamento`
- `SaudeMembro`
- `CriancaCepas`

---

## 🔐 Autenticação

O projeto suporta autenticação Firebase:

### **Frontend - Login com Firebase Auth**
```javascript
import { getAuth, signInWithEmailAndPassword } from 'firebase/auth';

const auth = getAuth();

async function login(email, password) {
  try {
    const userCredential = await signInWithEmailAndPassword(auth, email, password);
    const user = userCredential.user;
    
    // Token é automaticamente incluído nas requisições
    console.log('Usuário logado:', user.uid);
  } catch (error) {
    console.error('Erro no login:', error);
  }
}
```

### **Backend - Verificação Automática**

O middleware em `functions/index.js` verifica automaticamente o token:
- Se token válido → adiciona `req.user` e `req.headers['x-user']`
- Se inválido → continua sem autenticação (rotas públicas)

---

## 🛠️ Troubleshooting

### **Erro: Oracle Client não inicializado**
```bash
# Certifique-se que instant client está em backend/instant/
# Baixar: https://www.oracle.com/database/technologies/instant-client/downloads.html
```

### **Erro: Wallet não encontrado**
```bash
# Certifique-se que wallet está em backend/wallet/
# Arquivos necessários: cwallet.sso, tnsnames.ora, sqlnet.ora
```

### **Erro: Firebase Functions timeout**
```javascript
// Aumentar timeout em functions/index.js:
exports.api = functions
    .runWith({ timeoutSeconds: 540 }) // 9 minutos (máximo)
    .https.onRequest(app);
```

### **Erro: CORS no Firebase**
```javascript
// Já configurado em functions/index.js:
app.use(cors({ origin: true }));
```

---

## 📊 Monitoramento

### **Firebase Console**
```
https://console.firebase.google.com/project/SEU-PROJETO
```
- Functions: Métricas de uso, erros, logs
- Authentication: Usuários cadastrados
- Usage: Custos e quotas

### **Logs em Tempo Real**
```bash
firebase functions:log
```

---

## 💰 Custos Estimados

### **Firebase Functions**
- **Grátis**: 2M invocações/mês + 400k GB-s/mês
- **Pago**: ~$0.40 por 1M invocações adicionais

### **Oracle Database**
- Mantém seus custos atuais (Oracle Cloud)

---

## 📚 Próximos Passos

1. ✅ Estrutura criada
2. ⏳ Configurar Firebase Project no console
3. ⏳ Atualizar credenciais em `firebase.js`
4. ⏳ Testar localmente com emulators
5. ⏳ Deploy para produção
6. ⏳ Criar telas do app mobile

---

## 🆘 Suporte

- **Firebase Docs**: https://firebase.google.com/docs
- **Oracle Node.js**: https://oracle.github.io/node-oracledb/
- **React Native**: https://reactnative.dev/
- **Expo**: https://docs.expo.dev/

---

**Criado em**: 2025-01-20
**Versão**: 1.0.0
