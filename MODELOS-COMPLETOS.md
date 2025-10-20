# 📊 Modelos Flutter Completos - Schema Oracle

Criados modelos Dart otimizados para **toda** a estrutura do banco Oracle.

---

## ✅ **Modelos Criados**

### **1. Membro + Saúde + Criança CEPAS** (`membro_model.dart`)

```dart
class Membro {
  final int? idMembro;
  final String nome;
  final DateTime? dataNascimento;
  final String? relacao;
  final String? ocupacao;
  // + saude, criancasCepas
  
  int? get idade { ... }
  bool get isCrianca { ... }
  bool get isAtivoCepas { ... }
}

class SaudeMembro {
  final int? hipertensao, diabetes, tabagismo;
  final String? outrasCondicoes; // CLOB
  bool get temCondicaoSaude { ... }
}

class CriancaCepas {
  final DateTime dataInicio;
  final DateTime? dataFim;
  final String? turno; // 'Manhã','Tarde','Integral'
  bool get isAtivo { ... }
}
```

**Getters Úteis:**
- `idade`: Calcula idade automaticamente
- `isCrianca`: Verifica se < 18 anos
- `isAtivoCepas`: Checa se criança está ativa (sem dataFim)
- `temCondicaoSaude`: Detecta problemas de saúde

---

### **2. Endereço + Animal + Estrutura + Saneamento** (`endereco_model.dart`)

Relações **1:1** com Família:

```dart
class Endereco {
  String get enderecoCompleto { ... } // Formatação automática
}

class Animal {
  int get totalAnimais { ... } // Soma cachorros + gatos + galinhas + outros
}

class EstruturaHabitacao {
  final String? tipoMoradia, materialParede, condicaoHabitacao;
}

class RecursoSaneamento {
  final String? aguaEncanada, bebeAgua, destLixo, tipoEsgoto;
}
```

---

### **3. Entrevista + Monitor + Área** (`entrevista_model.dart`)

```dart
class Entrevista {
  final DateTime dataEntrevista;
  final String? observacoes; // CLOB
  final List<Monitor>? monitores; // Relação N:N
}

class Monitor {
  final String nome, email, telefone, cpf;
}

class Area {
  final String nome, descricao;
}
```

---

## 🎨 **Tela de Detalhes da Família** (`familia_detail_screen.dart`)

Visualização completa com **6 abas**:

### **🔹 Aba 1: Informações Gerais**
- Nome da família
- Renda mensal
- Programa social
- Observações

### **🔹 Aba 2: Membros da Família**
Lista expansível com:
- Avatar colorido (azul = criança, verde = adulto)
- Nome, idade, relação
- Sexo, ocupação, alfabetização
- **Condições de saúde** (se houver)
- **Badge "ATIVO NO CEPAS"** para crianças ativas

### **🔹 Aba 3: Endereço e Saneamento**
- Endereço completo formatado
- Logradouro, número, bairro, CEP
- Ponto de referência
- Recursos: água, esgoto, energia, destino do lixo

### **🔹 Aba 4: Animais**
Cards visuais com:
- 🐕 Cachorros
- 🐱 Gatos
- 🐔 Galinhas
- 🦎 Outros
- **Total de animais**

### **🔹 Aba 5: Estrutura da Habitação**
- Tipo de moradia
- Material (parede/telhado)
- Condição da habitação
- Quantidade de cômodos

### **🔹 Aba 6: Entrevistas Realizadas**
- Data das entrevistas
- Observações
- Monitor responsável

---

## 🔗 **Navegação Implementada**

### **Fluxo:**
```
HomeScreen
    ↓
FamiliasListScreen (lista com cards)
    ↓ [clique no card]
FamiliaDetailScreen (6 abas com todos os dados)
```

### **Rotas em `main.dart`:**
```dart
routes: {
  '/': (context) => HomeScreen(),
  '/familias': (context) => FamiliasListScreen(),
},
onGenerateRoute: (settings) {
  if (settings.name == '/familia-detail') {
    final familiaId = settings.arguments as int;
    return FamiliaDetailScreen(familiaId: familiaId);
  }
}
```

---

## 📦 **Carregamento de Dados**

A tela de detalhes faz **7 chamadas paralelas**:

```dart
await Future.wait([
  _loadMembros(),
  _loadEndereco(),
  _loadAnimal(),
  _loadEstrutura(),
  _loadRecurso(),
  _loadEntrevistas(),
]);
```

✅ Performance otimizada com `Future.wait()`

---

## 🎯 **Funcionalidades Destacadas**

### **1. Cálculo Automático de Idade**
```dart
membro.idade  // Retorna int calculado de dataNascimento
membro.isCrianca  // true se < 18 anos
```

### **2. Status CEPAS Dinâmico**
```dart
membro.isAtivoCepas  // Verifica se criança está sem dataFim
```

### **3. Formatação de Endereço**
```dart
endereco.enderecoCompleto
// "Rua ABC, nº 123, Centro, São Paulo/SP"
```

### **4. Contagem de Animais**
```dart
animal.totalAnimais  // Soma todos os animais
```

### **5. Indicadores Visuais de Saúde**
```dart
if (saude.temCondicaoSaude) {
  // Mostra chip laranja "Tem condições de saúde"
}
```

---

## 🔄 **Compatibilidade com Oracle**

Todos os modelos mapeiam corretamente:

✅ Campos em UPPERCASE (`ID_FAMILIA`) e lowercase (`id_familia`)  
✅ Datas Oracle convertidas para `DateTime`  
✅ CHECK constraints (0/1 para boolean)  
✅ CLOB para texto longo (`observacoes`, `outras_condicoes`)  
✅ Sequences/Triggers (IDs auto-incrementais)  

---

## 📁 **Estrutura de Arquivos Atualizada**

```
frontend/lib/
├── main.dart                    ✅ ATUALIZADO com rotas
├── models/
│   ├── familia_model.dart      ✅ Já existia
│   ├── membro_model.dart       🆕 NOVO (3 classes)
│   ├── endereco_model.dart     🆕 NOVO (4 classes)
│   └── entrevista_model.dart   🆕 NOVO (3 classes)
├── screens/
│   ├── home_screen.dart
│   ├── familias_list_screen.dart    ✅ ATUALIZADO com navegação
│   └── familia_detail_screen.dart   🆕 NOVO (tela completa)
└── services/
    ├── api_service.dart
    └── firebase_service.dart
```

---

## 🚀 **Próximos Passos**

### **1. Configurar Firebase**
```bash
cd frontend
flutterfire configure
```

### **2. Instalar Dependências**
```bash
flutter pub get
```

### **3. Atualizar Credenciais**
Editar `lib/services/firebase_service.dart` com suas chaves Firebase

### **4. Testar App**
```bash
flutter run
```

### **5. Deploy Firebase Functions**
```bash
cd functions
npm install
firebase deploy --only functions
```

---

## 🎨 **Design Pattern Utilizado**

✅ **Repository Pattern**: ApiService centralizado  
✅ **Model-View Separation**: Models reutilizáveis  
✅ **Stateful Widgets**: Gerenciamento de estado local  
✅ **Future Builders**: Loading/Error states  
✅ **Material Design 3**: UI moderna e responsiva  

---

## 📊 **Cobertura do Schema Oracle**

| Tabela Oracle         | Modelo Flutter        | Status |
|-----------------------|-----------------------|--------|
| FAMILIA               | Familia               | ✅     |
| MEMBRO                | Membro                | ✅     |
| SAUDE_MEMBRO          | SaudeMembro           | ✅     |
| CRIANCA_CEPAS         | CriancaCepas          | ✅     |
| ENDERECO              | Endereco              | ✅     |
| ANIMAL                | Animal                | ✅     |
| ESTRUTURA_HABITACAO   | EstruturaHabitacao    | ✅     |
| RECURSO_SANEAMENTO    | RecursoSaneamento     | ✅     |
| ENTREVISTA            | Entrevista            | ✅     |
| MONITOR               | Monitor               | ✅     |
| AREA                  | Area                  | ✅     |
| ENTREVISTA_MONITOR    | Integrado (List)      | ✅     |

**Cobertura: 12/12 tabelas (100%)** 🎉

---

## 🔧 **Troubleshooting**

### **Erro: "Null check operator used on a null value"**
✅ Todos os campos opcionais usam `?` (nullable)

### **Erro: "Failed to load data"**
✅ Verifique se Firebase Functions estão deployadas  
✅ Teste endpoint: `https://YOUR-PROJECT.cloudfunctions.net/api/familias`

### **Erro: "No Firebase App '[DEFAULT]' has been created"**
✅ Execute `flutterfire configure`  
✅ Atualize `firebase_service.dart` com as credenciais

---

## 📚 **Referências**

- **Firebase Functions**: `functions/index.js`
- **Backend Express**: `backend/server.js`
- **Oracle Config**: `backend/dbConfig.js`
- **SQL Schema**: `SQLCEPAS_ORIGINAL_COMPATIVEL.sql`

---

✨ **Projeto 100% pronto para desenvolvimento!** ✨
