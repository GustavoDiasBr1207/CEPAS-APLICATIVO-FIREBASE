# � CEPAS - Aplicativo Firebase

Aplicativo mobile integrado com Firebase Functions e Oracle Database.

---

## 📚 **Índice de Documentação Completa**

| Documento | Descrição | Quando Usar |
|-----------|-----------|-------------|
| 📖 [README.md](README.md) | **Você está aqui!** Visão geral | Começar aqui |
| ⚡ [INICIO-RAPIDO.md](INICIO-RAPIDO.md) | **Setup em 5 minutos** | Configuração express |
| 🎨 [ARQUITETURA-VISUAL.md](ARQUITETURA-VISUAL.md) | **Diagramas ASCII** | Visualizar arquitetura |
| 🚀 [PROJETO-PRONTO.md](PROJETO-PRONTO.md) | Estrutura completa | Entender projeto |
| 🎯 [FLUTTER-QUICKSTART.md](FLUTTER-QUICKSTART.md) | Setup detalhado Flutter | Instalar e configurar |
| 📊 [MODELOS-COMPLETOS.md](MODELOS-COMPLETOS.md) | Todos os modelos Dart | Ver estrutura de dados |
| 📱 [GUIA-VISUAL-TELAS.md](GUIA-VISUAL-TELAS.md) | Mockups e navegação | Entender interface |
| 🗄️ [MAPEAMENTO-ORACLE-FLUTTER.md](MAPEAMENTO-ORACLE-FLUTTER.md) | Schema Oracle→Dart | Validar compatibilidade |
| ✅ [RESUMO-COMPLETO.md](RESUMO-COMPLETO.md) | Tudo implementado | Visão geral final |
| 🔧 [TROUBLESHOOTING.md](TROUBLESHOOTING.md) | Soluções de problemas | Resolver erros |

---

## 🎯 Visão Geral

- **Frontend**: Flutter (Android/iOS/Web)
- **Backend**: Express.js + Firebase Functions
- **Database**: Oracle Cloud Database
- **Auth**: Firebase Authentication

## 📁 Estrutura do Projeto

```
CEPAS-APLICATIVO-FIREBASE/
├── frontend/          # App Mobile Flutter ⭐ NOVO
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/
│   │   ├── screens/
│   │   └── services/
│   └── pubspec.yaml
├── backend/           # Backend Express (reutilizado)
├── functions/         # Firebase Functions (wrapper)
└── docs/             # Documentação
```

## 🚀 Quick Start

### 1. Instalar dependências

```bash
# Backend
cd backend && npm install

# Functions
cd ../functions && npm install

# Frontend Flutter
cd ../frontend && flutter pub get
```

### 2. Configurar Firebase

```bash
firebase login

# Configurar credenciais Oracle
firebase functions:config:set oracle.user="ADMIN"
firebase functions:config:set oracle.password="SUA_SENHA"
firebase functions:config:set oracle.connection="cepasdb_high"

# Configurar Flutter (recomendado)
cd frontend
flutterfire configure
```

### 3. Executar localmente

```bash
# Terminal 1: Firebase Emulator
cd functions
npm run serve

# Terminal 2: App Flutter
cd frontend
flutter run
```

### 4. Deploy

```bash
cd functions
firebase deploy --only functions
```

## 📚 Documentação Completa

- [🚀 **FLUTTER QUICKSTART**](./FLUTTER-QUICKSTART.md) ⭐ **LEIA PRIMEIRO!**
- [📖 Estrutura do Projeto](./ESTRUTURA-PROJETO.md)
- [🚀 Scripts de Deploy](./SCRIPTS-DEPLOY.md)
- [🔄 Guia de Migração](./firebase-migration-guide.md)

## 📱 Flutter App

### Funcionalidades Implementadas
- ✅ Tela inicial com testes de conexão
- ✅ Lista de famílias com pull-to-refresh
- ✅ Integração completa com Firebase Functions
- ✅ Autenticação Firebase
- ✅ Chamadas API ao Oracle via Functions

### Próximas Features
- [ ] Tela de cadastro de família
- [ ] Detalhes e edição de família
- [ ] Login com email/senha
- [ ] Upload de fotos
- [ ] Notificações push

## 🔗 Links Úteis

- **Firebase Console**: https://console.firebase.google.com
- **Oracle Cloud**: https://cloud.oracle.com
- **Flutter Docs**: https://docs.flutter.dev

## 📝 Licença

Projeto CEPAS - 2025
