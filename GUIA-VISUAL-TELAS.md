# 📱 Guia Visual das Telas - CEPAS App

Interface completa do aplicativo Flutter com navegação e dados reais do Oracle.

---

## 🏠 **1. TELA HOME** (`home_screen.dart`)

```
╔══════════════════════════════════╗
║  🏡 CEPAS Mobile                 ║
╠══════════════════════════════════╣
║                                  ║
║    📊 Status da Conexão          ║
║    ┌──────────────────────────┐ ║
║    │ ✅ Firebase conectado    │ ║
║    │ ✅ Backend online        │ ║
║    │ ✅ Oracle Database OK    │ ║
║    └──────────────────────────┘ ║
║                                  ║
║    🔘 Ver Todas as Famílias      ║
║                                  ║
║    🔘 Cadastrar Nova Família     ║
║                                  ║
║    🔘 Buscar Família             ║
║                                  ║
║    🔘 Relatórios                 ║
║                                  ║
╚══════════════════════════════════╝
```

**Funcionalidades:**
- Teste de conexão Firebase/Backend/Oracle
- Navegação para lista de famílias
- Acesso rápido a funcionalidades principais

---

## 📋 **2. LISTA DE FAMÍLIAS** (`familias_list_screen.dart`)

```
╔══════════════════════════════════╗
║ ← 👨‍👩‍👧‍👦 Famílias CEPAS    🔄    ║
╠══════════════════════════════════╣
║  12 família(s) cadastrada(s)     ║
╠══════════════════════════════════╣
║                                  ║
║  ╭──────────────────────────╮   ║
║  │ Família Silva        #1  │   ║
║  │ ─────────────────────────│   ║
║  │ 👤 Maria Silva           │   ║
║  │ 👥 4 membros             │   ║
║  │ 📍 Rua ABC, Centro       │   ║
║  │ ☎️  (11) 98765-4321      │   ║
║  │                          │   ║
║  │ ✅ 2 crianças ativas  📅│   ║
║  ╰──────────────────────────╯   ║
║                                  ║
║  ╭──────────────────────────╮   ║
║  │ Família Santos       #2  │   ║
║  │ ─────────────────────────│   ║
║  │ 👤 João Santos           │   ║
║  │ 👥 3 membros             │   ║
║  │ 📍 Av. XYZ, Bairro Novo  │   ║
║  │ ☎️  (11) 91234-5678      │   ║
║  │                          │   ║
║  │ ⭕ Sem crianças       📅│   ║
║  ╰──────────────────────────╯   ║
║                                  ║
╠══════════════════════════════════╣
║             [+ Nova Família]     ║
╚══════════════════════════════════╝
```

**Recursos:**
- Pull-to-refresh (arraste para atualizar)
- Cards com informações resumidas
- Indicador de crianças ativas no CEPAS
- Clique para ver detalhes completos

---

## 🔍 **3. DETALHES DA FAMÍLIA** (`familia_detail_screen.dart`)

### **ESTRUTURA COM 6 ABAS:**

```
╔══════════════════════════════════╗
║ ← Família Silva                  ║
╠══════════════════════════════════╣
║ Geral│Membros│End│🐾│🏠│📋       ║
╠══════════════════════════════════╣
```

---

### **🔹 ABA 1: GERAL**

```
║ ╭────────────────────────────╮ ║
║ │ Informações da Família     │ ║
║ │ ──────────────────────────│ ║
║ │ Nome:      Família Silva   │ ║
║ │ Renda:     R$ 2.500,00     │ ║
║ │ Programa:  Bolsa Família   │ ║
║ │ Obs:       Família presente│ ║
║ │            desde 2020      │ ║
║ ╰────────────────────────────╯ ║
```

---

### **🔹 ABA 2: MEMBROS**

```
║ ╭────────────────────────────╮ ║
║ │ 🔵 Maria Silva ▼          │ ║
║ │    Responsável • 35 anos   │ ║
║ │    ────────────────────────│ ║
║ │    Sexo:        Feminino   │ ║
║ │    Ocupação:    Do Lar     │ ║
║ │    Alfabetizado: Sim       │ ║
║ │    Religião:    Católica   │ ║
║ ╰────────────────────────────╯ ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ 🔵 João Silva ▼           │ ║
║ │    Filho • 8 anos          │ ║
║ │    ────────────────────────│ ║
║ │    Sexo:        Masculino  │ ║
║ │    Ocupação:    Estudante  │ ║
║ │    ✅ ATIVO NO CEPAS       │ ║
║ │    Turno: Manhã            │ ║
║ ╰────────────────────────────╯ ║
```

**Destaques:**
- Avatar azul = criança (< 18 anos)
- Avatar verde = adulto
- Badge verde para crianças ativas no CEPAS
- Expansível para ver todos os dados

---

### **🔹 ABA 3: ENDEREÇO**

```
║ ╭────────────────────────────╮ ║
║ │ Endereço                   │ ║
║ │ ──────────────────────────│ ║
║ │ Completo:   Rua ABC, nº 123│ ║
║ │             Centro         │ ║
║ │             São Paulo/SP   │ ║
║ │ Logradouro: Rua ABC        │ ║
║ │ Número:     123            │ ║
║ │ Bairro:     Centro         │ ║
║ │ CEP:        01234-567      │ ║
║ │ Referência: Perto da praça │ ║
║ ╰────────────────────────────╯ ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ Saneamento                 │ ║
║ │ ──────────────────────────│ ║
║ │ Água:       Rede pública   │ ║
║ │ Bebe Água:  Filtrada       │ ║
║ │ Lixo:       Coleta pública │ ║
║ │ Esgoto:     Rede geral     │ ║
║ │ Energia:    Sim            │ ║
║ ╰────────────────────────────╯ ║
```

---

### **🔹 ABA 4: ANIMAIS**

```
║      Total: 6 animais          ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ 🐕 Cachorros           2   │ ║
║ ╰────────────────────────────╯ ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ 🐱 Gatos               1   │ ║
║ ╰────────────────────────────╯ ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ 🐔 Galinhas            3   │ ║
║ ╰────────────────────────────╯ ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ 🦎 Outros              0   │ ║
║ ╰────────────────────────────╯ ║
```

---

### **🔹 ABA 5: ESTRUTURA**

```
║ ╭────────────────────────────╮ ║
║ │ Estrutura da Habitação     │ ║
║ │ ──────────────────────────│ ║
║ │ Tipo:       Casa própria   │ ║
║ │ Parede:     Alvenaria      │ ║
║ │ Telhado:    Laje           │ ║
║ │ Condição:   Boa            │ ║
║ │ Cômodos:    4              │ ║
║ │ Obs:        Casa bem       │ ║
║ │             conservada     │ ║
║ ╰────────────────────────────╯ ║
```

---

### **🔹 ABA 6: ENTREVISTAS**

```
║ ╭────────────────────────────╮ ║
║ │ 📋 Data: 15/01/2024        │ ║
║ │    Primeira visita à casa  │ ║
║ │    Monitor: Carlos Silva   │ ║
║ ╰────────────────────────────╯ ║
║                                ║
║ ╭────────────────────────────╮ ║
║ │ 📋 Data: 20/03/2024        │ ║
║ │    Acompanhamento mensal   │ ║
║ │    Monitor: Ana Costa      │ ║
║ ╰────────────────────────────╯ ║
```

---

## 🎨 **Design System**

### **Cores:**
```dart
Primary:   Colors.green         // Verde principal
Accent:    Colors.green[100]    // Verde claro
Error:     Colors.red
Warning:   Colors.orange
Info:      Colors.blue
Success:   Colors.green[700]
```

### **Ícones:**
- 🏠 Família
- 👥 Membros
- 📍 Endereço
- 🐾 Animais
- 🏡 Estrutura
- 📋 Entrevistas
- ✅ Status ativo
- ⭕ Inativo

### **Cards:**
- Elevation: 2-3
- BorderRadius: 10
- Padding: 15-16

---

## 🔄 **Fluxo de Navegação**

```
┌─────────────┐
│ HomeScreen  │
└──────┬──────┘
       │
       ▼
┌─────────────────┐
│ FamiliasListScreen │
└──────┬──────────┘
       │ [clique no card]
       ▼
┌─────────────────────┐
│ FamiliaDetailScreen │
│  ┌─────────────┐    │
│  │ 6 Abas      │    │
│  └─────────────┘    │
└─────────────────────┘
```

---

## 📊 **Estados de Carregamento**

### **Loading:**
```
╔══════════════════════════════════╗
║                                  ║
║         ⏳                       ║
║    Carregando famílias...        ║
║                                  ║
╚══════════════════════════════════╝
```

### **Erro:**
```
╔══════════════════════════════════╗
║         ❌                       ║
║  Erro ao carregar famílias       ║
║                                  ║
║  [Tentar Novamente]              ║
╚══════════════════════════════════╝
```

### **Vazio:**
```
╔══════════════════════════════════╗
║         📭                       ║
║  Nenhuma família cadastrada      ║
║                                  ║
║  [Cadastrar Primeira Família]    ║
╚══════════════════════════════════╝
```

---

## ✅ **Checklist de Implementação**

### **Modelos (100%)**
- [x] Familia
- [x] Membro + SaudeMembro + CriancaCepas
- [x] Endereco + Animal + Estrutura + Saneamento
- [x] Entrevista + Monitor + Area

### **Telas (60%)**
- [x] HomeScreen
- [x] FamiliasListScreen
- [x] FamiliaDetailScreen
- [ ] FamiliaFormScreen (próximo)
- [ ] LoginScreen (próximo)
- [ ] RelatoriosScreen (futuro)

### **Funcionalidades**
- [x] Navegação entre telas
- [x] Carregamento de dados do Oracle
- [x] Pull-to-refresh
- [x] Estados de loading/erro/vazio
- [x] Visualização completa de família
- [ ] Cadastro de família (próximo)
- [ ] Edição de dados (próximo)
- [ ] Autenticação (próximo)

---

## 🚀 **Como Testar**

### **1. Configurar Firebase**
```bash
cd frontend
flutterfire configure
flutter pub get
```

### **2. Executar App**
```bash
flutter run
```

### **3. Testar Fluxo**
1. Abrir app → HomeScreen
2. Clicar "Ver Famílias" → Lista
3. Clicar em card → Detalhes
4. Navegar pelas 6 abas
5. Voltar para lista

---

## 📱 **Compatibilidade**

✅ **Android**: API 21+ (Android 5.0+)  
✅ **iOS**: iOS 12+  
✅ **Web**: Navegadores modernos  
✅ **Responsivo**: Adapta a diferentes tamanhos

---

## 🎯 **Próximas Telas a Implementar**

### **1. FamiliaFormScreen** (Prioridade Alta)
- Formulário multi-etapas
- Validação de campos obrigatórios
- Upload para Firebase Functions

### **2. LoginScreen** (Prioridade Alta)
- Autenticação Firebase
- Email/senha ou Google
- Gerenciamento de sessão

### **3. RelatoriosScreen** (Prioridade Média)
- Estatísticas do CEPAS
- Gráficos (crianças ativas, áreas, etc.)
- Exportação PDF

---

✨ **Interface completa e funcional!** ✨
