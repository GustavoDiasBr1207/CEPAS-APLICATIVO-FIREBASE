// lib/screens/forms/steps/step_1_identificacao.dart
// Etapa 1: Identificação da Família

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Step1Identificacao extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;

  const Step1Identificacao({
    Key? key,
    required this.formKey,
    required this.formData,
  }) : super(key: key);

  @override
  State<Step1Identificacao> createState() => _Step1IdentificacaoState();
}

class _Step1IdentificacaoState extends State<Step1Identificacao> {
  final TextEditingController _nomeFamiliaController = TextEditingController();
  final TextEditingController _rendaController = TextEditingController();
  final TextEditingController _observacoesController = TextEditingController();

  String? _selectedArea;
  String? _selectedPrograma;

  final List<String> _areas = [
    'Área 1 - Centro',
    'Área 2 - Zona Norte',
    'Área 3 - Zona Sul',
    'Área 4 - Zona Leste',
    'Área 5 - Zona Oeste',
  ];

  final List<String> _programasSociais = [
    'Nenhum',
    'Bolsa Família',
    'Auxílio Brasil',
    'BPC (Benefício de Prestação Continuada)',
    'Seguro Defeso',
    'Outros',
  ];

  @override
  void initState() {
    super.initState();
    _loadExistingData();
  }

  void _loadExistingData() {
    _nomeFamiliaController.text = widget.formData['nome_familia'] ?? '';
    _rendaController.text = widget.formData['renda']?.toString() ?? '';
    _observacoesController.text = widget.formData['observacoes'] ?? '';
    _selectedArea = widget.formData['area'];
    _selectedPrograma = widget.formData['programa_social'];
  }

  @override
  void dispose() {
    _nomeFamiliaController.dispose();
    _rendaController.dispose();
    _observacoesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Cabeçalho estilo IBGE
          _buildHeader(),
          const SizedBox(height: 24),

          // Card com instruções
          _buildInstructionCard(),
          const SizedBox(height: 24),

          // Nome da Família
          _buildSectionTitle('1. Identificação da Família'),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nomeFamiliaController,
            decoration: const InputDecoration(
              labelText: 'Nome da Família *',
              hintText: 'Ex: Família Silva',
              prefixIcon: Icon(Icons.family_restroom),
              border: OutlineInputBorder(),
              helperText: 'Identifique a família pelo sobrenome principal',
            ),
            textCapitalization: TextCapitalization.words,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Nome da família é obrigatório';
              }
              if (value.trim().length < 3) {
                return 'Nome deve ter pelo menos 3 caracteres';
              }
              return null;
            },
            onSaved: (value) {
              widget.formData['nome_familia'] = value?.trim();
            },
          ),

          const SizedBox(height: 24),

          // Área de Atuação
          _buildSectionTitle('2. Área de Atuação do CEPAS'),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _selectedArea,
            decoration: const InputDecoration(
              labelText: 'Área *',
              prefixIcon: Icon(Icons.location_on),
              border: OutlineInputBorder(),
              helperText: 'Selecione a área geográfica da família',
            ),
            items: _areas.map((String area) {
              return DropdownMenuItem<String>(
                value: area,
                child: Text(area),
              );
            }).toList(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Selecione uma área';
              }
              return null;
            },
            onChanged: (String? newValue) {
              setState(() {
                _selectedArea = newValue;
              });
            },
            onSaved: (value) {
              widget.formData['area'] = value;
            },
          ),

          const SizedBox(height: 24),

          // Renda Familiar
          _buildSectionTitle('3. Situação Econômica'),
          const SizedBox(height: 16),
          TextFormField(
            controller: _rendaController,
            decoration: const InputDecoration(
              labelText: 'Renda Familiar Mensal (R\$)',
              hintText: '0,00',
              prefixIcon: Icon(Icons.attach_money),
              border: OutlineInputBorder(),
              helperText: 'Informe a renda mensal total da família',
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
            ],
            onSaved: (value) {
              if (value != null && value.isNotEmpty) {
                widget.formData['renda'] = double.tryParse(value);
              }
            },
          ),

          const SizedBox(height: 20),

          // Programa Social
          DropdownButtonFormField<String>(
            value: _selectedPrograma,
            decoration: const InputDecoration(
              labelText: 'Programa Social',
              prefixIcon: Icon(Icons.account_balance),
              border: OutlineInputBorder(),
              helperText: 'A família participa de algum programa social?',
            ),
            items: _programasSociais.map((String programa) {
              return DropdownMenuItem<String>(
                value: programa,
                child: Text(programa),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedPrograma = newValue;
              });
            },
            onSaved: (value) {
              widget.formData['programa_social'] = value;
            },
          ),

          const SizedBox(height: 24),

          // Observações
          _buildSectionTitle('4. Observações Gerais'),
          const SizedBox(height: 16),
          TextFormField(
            controller: _observacoesController,
            decoration: const InputDecoration(
              labelText: 'Observações',
              hintText: 'Informações adicionais sobre a família...',
              prefixIcon: Icon(Icons.note),
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            maxLines: 4,
            maxLength: 500,
            textCapitalization: TextCapitalization.sentences,
            onSaved: (value) {
              widget.formData['observacoes'] = value?.trim();
            },
          ),

          const SizedBox(height: 32),

          // Avisos importantes
          _buildImportantNotice(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade700,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.assignment, color: Colors.white, size: 32),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'CADASTRO DE FAMÍLIA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            'Etapa 1 de 7 - Identificação',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        border: Border.all(color: Colors.blue.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Colors.blue.shade700, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Como preencher esta etapa',
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '• Preencha os dados básicos de identificação\n'
                  '• Campos com * são obrigatórios\n'
                  '• Você pode voltar para corrigir depois',
                  style: TextStyle(
                    color: Colors.blue.shade800,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildImportantNotice() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        border: Border.all(color: Colors.orange.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber, color: Colors.orange.shade700, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Importante: As informações coletadas são confidenciais e serão usadas '
              'exclusivamente para atividades do CEPAS.',
              style: TextStyle(
                color: Colors.orange.shade900,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
