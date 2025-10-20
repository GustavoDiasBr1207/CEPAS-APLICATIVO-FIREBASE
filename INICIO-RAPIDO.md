# ⚡ INÍCIO RÁPIDO - 5 Minutos

Execute estes comandos para começar imediatamente.

---

## 🚀 **Setup Completo em 5 Passos**

### **1️⃣ Configure Firebase (2 min)**
```bash
# Instale Firebase CLI (se não tiver)
npm install -g firebase-tools

# Faça login
firebase login

# Configure projeto Flutter
cd frontend
flutterfire configure
# ↑ Escolha seu projeto Firebase existente ou crie um novo
```

---

### **2️⃣ Instale Dependências (1 min)**
```bash
# Backend
cd ../backend
npm install

# Firebase Functions
cd ../functions
npm install

# Flutter
cd ../frontend
flutter pub get
```

---

### **3️⃣ Configure Credenciais Oracle (1 min)**
```bash
# Copie wallet para functions
cp -r backend/wallet functions/

# Configure variáveis Firebase
firebase functions:config:set \
  oracle.user="SEU_USER" \
  oracle.password="SUA_SENHA" \
  oracle.connectionString="SEU_CONNECTION_STRING"
```

---

### **4️⃣ Deploy Firebase Functions (30 seg)**
```bash
cd functions
firebase deploy --only functions

# Anote a URL retornada:
# https://YOUR-PROJECT.cloudfunctions.net/api
```

---

### **5️⃣ Execute Flutter App (30 seg)**
```bash
cd ../frontend

# Atualize URL no código (se necessário)
# lib/services/api_service.dart
# Linha 15: _baseUrl = 'https://YOUR-PROJECT.cloudfunctions.net/api';

# Execute
flutter run
```

---

## ✅ **Pronto!**

Seu app está rodando:
- ✅ Backend Express funcionando
- ✅ Firebase Functions deployadas
- ✅ Oracle Database conectado
- ✅ Flutter App executando

---

## 🧪 **Teste Rápido**

1. Abra o app
2. Clique em "Ver Famílias"
3. Se aparecer a lista, **SUCESSO!** 🎉

---

## ❌ **Algo deu errado?**

### **Problema: Functions não deployam**
```bash
# Verifique se está logado
firebase login

# Verifique projeto
firebase projects:list

# Use projeto correto
firebase use SEU_PROJETO_ID
```

### **Problema: Flutter não conecta**
```bash
# Reconfigure Firebase
flutterfire configure

# Limpe cache
flutter clean
flutter pub get

# Execute novamente
flutter run
```

### **Problema: Oracle não conecta**
```bash
# Verifique wallet
ls functions/wallet/
# Deve ter: cwallet.sso, tnsnames.ora, sqlnet.ora

# Verifique config
firebase functions:config:get

# Veja logs
firebase functions:log
```

---

## 📚 **Documentação Completa**

Para setup detalhado, consulte:
- [FLUTTER-QUICKSTART.md](FLUTTER-QUICKSTART.md) - Setup Flutter completo
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Soluções de problemas
- [PROJETO-PRONTO.md](PROJETO-PRONTO.md) - Arquitetura completa

---

## 🎯 **Próximos Passos**

1. Explore as 3 telas funcionais
2. Veja [GUIA-VISUAL-TELAS.md](GUIA-VISUAL-TELAS.md)
3. Analise modelos em [MODELOS-COMPLETOS.md](MODELOS-COMPLETOS.md)
4. Implemente formulário de cadastro

---

**Divirta-se codando! 🚀**
