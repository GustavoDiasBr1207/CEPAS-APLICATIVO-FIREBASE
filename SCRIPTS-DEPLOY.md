# ⚙️ Scripts de Configuração e Deploy

## 🚀 Setup Inicial Rápido

### 1. Configurar Firebase Project

```powershell
# Login no Firebase
firebase login

# Inicializar projeto (se ainda não inicializou)
# firebase init

# Configurar credenciais Oracle
firebase functions:config:set oracle.user="ADMIN"
firebase functions:config:set oracle.password="CepasDatabase@2025"
firebase functions:config:set oracle.connection="cepasdb_high"

# Verificar configuração
firebase functions:config:get
```

### 2. Instalar Dependências

```powershell
# Backend
cd backend
npm install

# Functions
cd ..\functions
npm install

# Frontend
cd ..\frontend
npm install
```

### 3. Copiar Wallet para Functions (se necessário)

```powershell
# Copiar wallet do backend para functions
xcopy backend\wallet functions\wallet /E /I /Y
```

---

## 🧪 Testes Locais

### Testar Backend Express (Isolado)

```powershell
cd backend
npm start

# Em outro terminal, testar:
curl http://localhost:3001/api/ping
```

### Testar Firebase Functions (Local)

```powershell
cd functions

# Iniciar emulador
npm run serve

# Em outro terminal, testar:
curl http://localhost:5001/cepas-app-firebase/us-central1/api/health
```

### Testar App Mobile

```powershell
cd frontend

# Iniciar Expo
npm start

# Abrir no navegador: http://localhost:19006
# Ou escanear QR code com Expo Go
```

---

## 🚢 Deploy para Produção

### Deploy Firebase Functions

```powershell
cd functions

# Deploy
firebase deploy --only functions

# Ver logs em tempo real
firebase functions:log --only api
```

### Atualizar App para Produção

Depois do deploy, atualizar `frontend/src/services/firebase.js`:

```javascript
// Comentar linha do emulator
// connectFunctionsEmulator(functions, 'localhost', 5001);
```

---

## 🔍 Diagnóstico de Problemas

### Verificar Conexão Oracle

```powershell
cd backend
node testOracle.js
```

### Ver Logs Firebase

```powershell
# Logs em tempo real
firebase functions:log

# Logs específicos
firebase functions:log --only api

# Últimas 100 linhas
firebase functions:log --limit 100
```

### Testar Endpoint Específico

```powershell
# PowerShell
$headers = @{ "Content-Type" = "application/json" }
$body = @{ username = "admin"; password = "cepas2025" } | ConvertTo-Json

Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5001/cepas-app-firebase/us-central1/api/api/login" `
  -Headers $headers `
  -Body $body
```

---

## 📦 Build App Mobile

### Android

```powershell
cd frontend

# Build APK
expo build:android

# Build AAB (Google Play)
expo build:android -t app-bundle
```

### iOS (requer Mac)

```powershell
cd frontend

# Build IPA
expo build:ios
```

---

## 🗑️ Limpeza e Reset

### Limpar node_modules

```powershell
# Backend
Remove-Item -Recurse -Force backend\node_modules

# Functions
Remove-Item -Recurse -Force functions\node_modules

# Frontend
Remove-Item -Recurse -Force frontend\node_modules

# Reinstalar tudo
cd backend; npm install
cd ..\functions; npm install
cd ..\frontend; npm install
```

### Reset Firebase Config

```powershell
# Remover configurações
firebase functions:config:unset oracle

# Reconfigurar
firebase functions:config:set oracle.user="ADMIN"
firebase functions:config:set oracle.password="CepasDatabase@2025"
firebase functions:config:set oracle.connection="cepasdb_high"
```

---

## 📊 Monitoramento

### Ver uso Firebase

```powershell
# Abrir console
firebase open

# Ver quota
firebase projects:list
```

### Analisar custos

```
https://console.firebase.google.com/project/SEU-PROJETO/usage
```

---

## 🔐 Segurança

### Proteger Credenciais

```powershell
# NUNCA commitar:
# - backend/wallet/*
# - functions/wallet/*
# - .env

# Adicionar ao .gitignore:
echo "backend/wallet/*" >> .gitignore
echo "functions/wallet/*" >> .gitignore
echo ".env" >> .gitignore
echo "backend/instant/*" >> .gitignore
```

### Configurar CORS Restrito (Produção)

Editar `functions/index.js`:

```javascript
// Permitir apenas seu domínio
app.use(cors({ 
  origin: 'https://seu-app.com',
  credentials: true 
}));
```

---

## 📱 Publicar App

### Google Play (Android)

```powershell
# 1. Build AAB
cd frontend
expo build:android -t app-bundle

# 2. Upload para Google Play Console
# https://play.google.com/console
```

### App Store (iOS)

```powershell
# 1. Build IPA (requer Mac)
cd frontend
expo build:ios

# 2. Upload via Transporter ou Xcode
```

---

## 🆘 Comandos Úteis

```powershell
# Ver versão Firebase CLI
firebase --version

# Ver projetos
firebase projects:list

# Trocar projeto
firebase use outro-projeto

# Ver functions deployadas
firebase functions:list

# Deletar function
firebase functions:delete nomeDaFunction

# Ver configuração
firebase functions:config:get

# Emuladores UI
firebase emulators:start --only functions,ui
```
