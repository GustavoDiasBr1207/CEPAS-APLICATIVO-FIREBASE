// lib/screens/forms/steps/step_2_endereco.dart
// Etapa 2: Endereço Residencial

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Step2Endereco extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;

  const Step2Endereco({
    Key? key,
    required this.formKey,
    required this.formData,
  }) : super(key: key);

  @override
  State<Step2Endereco> createState() => _Step2EnderecoState();
}

class _Step2EnderecoState extends State<Step2Endereco> {
  final TextEditingController _cepController = TextEditingController();
  final TextEditingController _logradouroController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController();
  final TextEditingController _complementoController = TextEditingController();
  final TextEditingController _bairroController = TextEditingController();
  final TextEditingController _cidadeController = TextEditingController();
  final TextEditingController _pontoReferenciaController = TextEditingController();

  String? _selectedEstado;

  final List<String> _estados = [
    'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'DF', 'ES', 'GO', 'MA',
    'MT', 'MS', 'MG', 'PA', 'PB', 'PR', 'PE', 'PI', 'RJ', 'RN',
    'RS', 'RO', 'RR', 'SC', 'SP', 'SE', 'TO'
  ];

  @override
  void initState() {
    super.initState();
    _loadExistingData();
  }

  void _loadExistingData() {
    _cepController.text = widget.formData['cep'] ?? '';
    _logradouroController.text = widget.formData['logradouro'] ?? '';
    _numeroController.text = widget.formData['numero'] ?? '';
    _complementoController.text = widget.formData['complemento'] ?? '';
    _bairroController.text = widget.formData['bairro'] ?? '';
    _cidadeController.text = widget.formData['cidade'] ?? '';
    _pontoReferenciaController.text = widget.formData['ponto_referencia'] ?? '';
    _selectedEstado = widget.formData['estado'];
  }

  @override
  void dispose() {
    _cepController.dispose();
    _logradouroController.dispose();
    _numeroController.dispose();
    _complementoController.dispose();
    _bairroController.dispose();
    _cidadeController.dispose();
    _pontoReferenciaController.dispose();
    super.dispose();
  }

  // Simula busca de CEP (integrar com API ViaCEP depois)
  void _buscarCEP() async {
    final cep = _cepController.text.replaceAll(RegExp(r'\D'), '');
    
    if (cep.length != 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('CEP inválido')),
      );
      return;
    }

    // TODO: Integrar com API ViaCEP
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Busca de CEP será implementada em breve'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Cabeçalho
          _buildHeader(),
          const SizedBox(height: 24),

          // Instruções
          _buildInstructionCard(),
          const SizedBox(height: 24),

          // CEP
          _buildSectionTitle('1. CEP'),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _cepController,
                  decoration: const InputDecoration(
                    labelText: 'CEP',
                    hintText: '00000-000',
                    prefixIcon: Icon(Icons.pin_drop),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(8),
                  ],
                  onSaved: (value) {
                    widget.formData['cep'] = value?.trim();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: ElevatedButton.icon(
                  onPressed: _buscarCEP,
                  icon: const Icon(Icons.search, size: 20),
                  label: const Text('Buscar'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Logradouro
          _buildSectionTitle('2. Endereço Completo'),
          const SizedBox(height: 16),
          TextFormField(
            controller: _logradouroController,
            decoration: const InputDecoration(
              labelText: 'Logradouro (Rua/Avenida) *',
              hintText: 'Ex: Rua das Flores',
              prefixIcon: Icon(Icons.signpost),
              border: OutlineInputBorder(),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Logradouro é obrigatório';
              }
              return null;
            },
            onSaved: (value) {
              widget.formData['logradouro'] = value?.trim();
            },
          ),

          const SizedBox(height: 16),

          // Número e Complemento
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: _numeroController,
                  decoration: const InputDecoration(
                    labelText: 'Número *',
                    hintText: '123',
                    prefixIcon: Icon(Icons.tag),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Número é obrigatório';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    widget.formData['numero'] = value?.trim();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _complementoController,
                  decoration: const InputDecoration(
                    labelText: 'Complemento',
                    hintText: 'Casa, Apto, Fundos...',
                    prefixIcon: Icon(Icons.home),
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.sentences,
                  onSaved: (value) {
                    widget.formData['complemento'] = value?.trim();
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Bairro
          TextFormField(
            controller: _bairroController,
            decoration: const InputDecoration(
              labelText: 'Bairro *',
              hintText: 'Ex: Centro',
              prefixIcon: Icon(Icons.location_city),
              border: OutlineInputBorder(),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Bairro é obrigatório';
              }
              return null;
            },
            onSaved: (value) {
              widget.formData['bairro'] = value?.trim();
            },
          ),

          const SizedBox(height: 16),

          // Cidade e Estado
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _cidadeController,
                  decoration: const InputDecoration(
                    labelText: 'Cidade *',
                    hintText: 'Ex: São Paulo',
                    prefixIcon: Icon(Icons.location_on),
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Cidade é obrigatória';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    widget.formData['cidade'] = value?.trim();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: DropdownButtonFormField<String>(
                  value: _selectedEstado,
                  decoration: const InputDecoration(
                    labelText: 'UF *',
                    prefixIcon: Icon(Icons.flag),
                    border: OutlineInputBorder(),
                  ),
                  items: _estados.map((String estado) {
                    return DropdownMenuItem<String>(
                      value: estado,
                      child: Text(estado),
                    );
                  }).toList(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'UF obrigatória';
                    }
                    return null;
                  },
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedEstado = newValue;
                    });
                  },
                  onSaved: (value) {
                    widget.formData['estado'] = value;
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Ponto de Referência
          _buildSectionTitle('3. Ponto de Referência'),
          const SizedBox(height: 16),
          TextFormField(
            controller: _pontoReferenciaController,
            decoration: const InputDecoration(
              labelText: 'Ponto de Referência',
              hintText: 'Ex: Próximo à praça central, ao lado do mercado...',
              prefixIcon: Icon(Icons.place),
              border: OutlineInputBorder(),
              helperText: 'Facilita a localização da residência',
            ),
            maxLines: 2,
            textCapitalization: TextCapitalization.sentences,
            onSaved: (value) {
              widget.formData['ponto_referencia'] = value?.trim();
            },
          ),

          const SizedBox(height: 32),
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
              Icon(Icons.home_outlined, color: Colors.white, size: 32),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'ENDEREÇO RESIDENCIAL',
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
            'Etapa 2 de 7 - Localização',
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
                  'Informações sobre o endereço',
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '• Informe o endereço atual da família\n'
                  '• Use o botão "Buscar" para preencher automaticamente pelo CEP\n'
                  '• Ponto de referência ajuda nas visitas',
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
}
