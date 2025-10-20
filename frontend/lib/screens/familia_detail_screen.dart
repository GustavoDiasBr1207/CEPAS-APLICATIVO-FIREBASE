// lib/screens/familia_detail_screen.dart
// Tela completa de visualização de família com todos os dados relacionados

import 'package:flutter/material.dart';
import '../models/familia_model.dart';
import '../models/membro_model.dart';
import '../models/endereco_model.dart';
import '../models/entrevista_model.dart';
import '../services/api_service.dart';

class FamiliaDetailScreen extends StatefulWidget {
  final int familiaId;

  const FamiliaDetailScreen({Key? key, required this.familiaId})
      : super(key: key);

  @override
  State<FamiliaDetailScreen> createState() => _FamiliaDetailScreenState();
}

class _FamiliaDetailScreenState extends State<FamiliaDetailScreen>
    with SingleTickerProviderStateMixin {
  final ApiService _apiService = ApiService();
  
  bool _isLoading = true;
  String? _error;

  // Dados
  Familia? _familia;
  List<Membro> _membros = [];
  Endereco? _endereco;
  Animal? _animal;
  EstruturaHabitacao? _estrutura;
  RecursoSaneamento? _recurso;
  List<Entrevista> _entrevistas = [];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _loadFamiliaCompleta();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadFamiliaCompleta() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Buscar família
      final familiaData = await _apiService.getFamilia(widget.familiaId);
      _familia = Familia.fromJson(familiaData);

      // Buscar dados relacionados em paralelo
      await Future.wait([
        _loadMembros(),
        _loadEndereco(),
        _loadAnimal(),
        _loadEstrutura(),
        _loadRecurso(),
        _loadEntrevistas(),
      ]);

      setState(() => _isLoading = false);
    } catch (e) {
      setState(() {
        _error = 'Erro ao carregar família: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMembros() async {
    final response = await _apiService.getByTable('membro');
    final List<dynamic> data = response['data'] ?? [];
    _membros = data
        .map((m) => Membro.fromJson(m))
        .where((m) => m.idFamilia == widget.familiaId)
        .toList();
  }

  Future<void> _loadEndereco() async {
    final response = await _apiService.getByTable('endereco');
    final List<dynamic> data = response['data'] ?? [];
    final enderecos = data
        .map((e) => Endereco.fromJson(e))
        .where((e) => e.idFamilia == widget.familiaId)
        .toList();
    if (enderecos.isNotEmpty) _endereco = enderecos.first;
  }

  Future<void> _loadAnimal() async {
    final response = await _apiService.getByTable('animal');
    final List<dynamic> data = response['data'] ?? [];
    final animais = data
        .map((a) => Animal.fromJson(a))
        .where((a) => a.idFamilia == widget.familiaId)
        .toList();
    if (animais.isNotEmpty) _animal = animais.first;
  }

  Future<void> _loadEstrutura() async {
    final response = await _apiService.getByTable('estrutura_habitacao');
    final List<dynamic> data = response['data'] ?? [];
    final estruturas = data
        .map((e) => EstruturaHabitacao.fromJson(e))
        .where((e) => e.idFamilia == widget.familiaId)
        .toList();
    if (estruturas.isNotEmpty) _estrutura = estruturas.first;
  }

  Future<void> _loadRecurso() async {
    final response = await _apiService.getByTable('recurso_saneamento');
    final List<dynamic> data = response['data'] ?? [];
    final recursos = data
        .map((r) => RecursoSaneamento.fromJson(r))
        .where((r) => r.idFamilia == widget.familiaId)
        .toList();
    if (recursos.isNotEmpty) _recurso = recursos.first;
  }

  Future<void> _loadEntrevistas() async {
    final response = await _apiService.getByTable('entrevista');
    final List<dynamic> data = response['data'] ?? [];
    _entrevistas = data
        .map((e) => Entrevista.fromJson(e))
        .where((e) => e.idFamilia == widget.familiaId)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_familia?.nomeFamilia ?? 'Carregando...'),
        bottom: _isLoading
            ? null
            : TabBar(
                controller: _tabController,
                isScrollable: true,
                tabs: const [
                  Tab(icon: Icon(Icons.info), text: 'Geral'),
                  Tab(icon: Icon(Icons.people), text: 'Membros'),
                  Tab(icon: Icon(Icons.home), text: 'Endereço'),
                  Tab(icon: Icon(Icons.pets), text: 'Animais'),
                  Tab(icon: Icon(Icons.house), text: 'Estrutura'),
                  Tab(icon: Icon(Icons.assignment), text: 'Entrevistas'),
                ],
              ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(_error!, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadFamiliaCompleta,
              child: const Text('Tentar Novamente'),
            ),
          ],
        ),
      );
    }

    return TabBarView(
      controller: _tabController,
      children: [
        _buildGeralTab(),
        _buildMembrosTab(),
        _buildEnderecoTab(),
        _buildAnimaisTab(),
        _buildEstruturaTab(),
        _buildEntrevistasTab(),
      ],
    );
  }

  // ABA GERAL
  Widget _buildGeralTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoCard(
            'Informações da Família',
            [
              _buildInfoRow('Nome', _familia!.nomeFamilia),
              _buildInfoRow('Renda', 'R\$ ${_familia!.renda ?? 'Não informado'}'),
              _buildInfoRow(
                  'Programa Social', _familia!.programaSocial ?? 'Não participa'),
              _buildInfoRow('Observações', _familia!.observacoes ?? '-'),
            ],
          ),
        ],
      ),
    );
  }

  // ABA MEMBROS
  Widget _buildMembrosTab() {
    if (_membros.isEmpty) {
      return const Center(child: Text('Nenhum membro cadastrado'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _membros.length,
      itemBuilder: (context, index) {
        final membro = _membros[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: membro.isCrianca ? Colors.blue : Colors.green,
              child: Text(membro.nome[0].toUpperCase()),
            ),
            title: Text(membro.nome),
            subtitle: Text(
              '${membro.relacao ?? "Sem relação"} • ${membro.idade ?? "?"} anos',
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('Sexo', membro.sexo ?? '-'),
                    _buildInfoRow('Ocupação', membro.ocupacao ?? '-'),
                    _buildInfoRow(
                        'Alfabetizado', membro.alfabetizado == 1 ? 'Sim' : 'Não'),
                    _buildInfoRow('Religião', membro.religiao ?? '-'),
                    if (membro.saude != null) ...[
                      const Divider(),
                      const Text('Saúde',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      if (membro.saude!.temCondicaoSaude)
                        Chip(
                          label: const Text('Tem condições de saúde'),
                          backgroundColor: Colors.orange[100],
                        ),
                    ],
                    if (membro.isAtivoCepas) ...[
                      const Divider(),
                      Chip(
                        label: const Text('ATIVO NO CEPAS'),
                        backgroundColor: Colors.green[100],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ABA ENDEREÇO
  Widget _buildEnderecoTab() {
    if (_endereco == null) {
      return const Center(child: Text('Endereço não cadastrado'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildInfoCard('Endereço', [
            _buildInfoRow('Endereço Completo', _endereco!.enderecoCompleto),
            _buildInfoRow('Logradouro', _endereco!.logradouro ?? '-'),
            _buildInfoRow('Número', _endereco!.numero ?? '-'),
            _buildInfoRow('Bairro', _endereco!.bairro ?? '-'),
            _buildInfoRow('CEP', _endereco!.cep ?? '-'),
            _buildInfoRow(
                'Ponto de Referência', _endereco!.pontoReferencia ?? '-'),
          ]),
          const SizedBox(height: 16),
          if (_recurso != null)
            _buildInfoCard('Saneamento', [
              _buildInfoRow('Água Encanada', _recurso!.aguaEncanada ?? '-'),
              _buildInfoRow('Fonte de Água', _recurso!.bebeAgua ?? '-'),
              _buildInfoRow('Destino Lixo', _recurso!.destLixo ?? '-'),
              _buildInfoRow('Tipo Esgoto', _recurso!.tipoEsgoto ?? '-'),
              _buildInfoRow('Energia Elétrica',
                  _recurso!.energiaEletrica == 1 ? 'Sim' : 'Não'),
            ]),
        ],
      ),
    );
  }

  // ABA ANIMAIS
  Widget _buildAnimaisTab() {
    if (_animal == null || _animal!.temAnimais != 1) {
      return const Center(child: Text('Família não possui animais'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Total: ${_animal!.totalAnimais} animais',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),
          _buildAnimalCard('Cachorros', _animal!.quantidadeCachorro ?? 0,
              Icons.pets, Colors.brown),
          _buildAnimalCard('Gatos', _animal!.quantidadeGato ?? 0,
              Icons.catching_pokemon, Colors.orange),
          _buildAnimalCard('Galinhas', _animal!.quantidadeGalinha ?? 0,
              Icons.egg, Colors.yellow),
          _buildAnimalCard('Outros', _animal!.quantidadeOutros ?? 0,
              Icons.cruelty_free, Colors.grey),
          if (_animal!.observacoes != null) ...[
            const SizedBox(height: 16),
            _buildInfoCard('Observações', [
              _buildInfoRow('', _animal!.observacoes!),
            ]),
          ],
        ],
      ),
    );
  }

  Widget _buildAnimalCard(
      String tipo, int quantidade, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(tipo),
        trailing: Text('$quantidade',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // ABA ESTRUTURA
  Widget _buildEstruturaTab() {
    if (_estrutura == null) {
      return const Center(child: Text('Estrutura não cadastrada'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _buildInfoCard('Estrutura da Habitação', [
        _buildInfoRow('Tipo de Moradia', _estrutura!.tipoMoradia ?? '-'),
        _buildInfoRow('Material Parede', _estrutura!.materialParede ?? '-'),
        _buildInfoRow('Material Telhado', _estrutura!.materialTelhado ?? '-'),
        _buildInfoRow('Condição', _estrutura!.condicaoHabitacao ?? '-'),
        _buildInfoRow('Quantidade de Cômodos',
            '${_estrutura!.quantidadeComodos ?? "-"}'),
        _buildInfoRow('Observações', _estrutura!.observacoes ?? '-'),
      ]),
    );
  }

  // ABA ENTREVISTAS
  Widget _buildEntrevistasTab() {
    if (_entrevistas.isEmpty) {
      return const Center(child: Text('Nenhuma entrevista realizada'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _entrevistas.length,
      itemBuilder: (context, index) {
        final entrevista = _entrevistas[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.assignment),
            title: Text(
              'Data: ${entrevista.dataEntrevista.day.toString().padLeft(2, '0')}/${entrevista.dataEntrevista.month.toString().padLeft(2, '0')}/${entrevista.dataEntrevista.year}',
            ),
            subtitle: Text(entrevista.observacoes ?? 'Sem observações'),
            trailing:
                Text(entrevista.usuarioResponsavel ?? '', style: const TextStyle(fontSize: 12)),
          ),
        );
      },
    );
  }

  // WIDGETS AUXILIARES
  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty) ...[
            SizedBox(
              width: 140,
              child: Text(label,
                  style: const TextStyle(fontWeight: FontWeight.w500)),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
