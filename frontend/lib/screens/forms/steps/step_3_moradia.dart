// lib/screens/forms/steps/step_3_moradia.dart
// Etapa 3: Características da Moradia

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Step3Moradia extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;

  const Step3Moradia({
    Key? key,
    required this.formKey,
    required this.formData,
  }) : super(key: key);

  @override
  State<Step3Moradia> createState() => _Step3MoradiaState();
}

class _Step3MoradiaState extends State<Step3Moradia> {
  String? _tipoMoradia;
  String? _materialParede;
  String? _materialTelhado;
  String? _condicaoHabitacao;
  int? _quantidadeComodos;

  final TextEditingController _observacoesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadExistingData();
  }

  void _loadExistingData() {
    _tipoMoradia = widget.formData['tipo_moradia'];
    _materialParede = widget.formData['material_parede'];
    _materialTelhado = widget.formData['material_telhado'];
    _condicaoHabitacao = widget.formData['condicao_habitacao'];
    _quantidadeComodos = widget.formData['quantidade_comodos'];
    _observacoesController.text = widget.formData['observacoes_moradia'] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader(),
          const SizedBox(height: 24),

          // Tipo de Moradia
          _buildSectionTitle('1. Tipo de Moradia'),
          const SizedBox(height: 16),
          _buildRadioGroup(
            label: 'Tipo de moradia *',
            options: ['Casa', 'Apartamento', 'Barraco', 'Cômodo', 'Outro'],
            value: _tipoMoradia,
            onChanged: (value) {
              setState(() => _tipoMoradia = value);
              widget.formData['tipo_moradia'] = value;
            },
          ),

          const SizedBox(height: 24),

          // Material da Parede
          _buildSectionTitle('2. Material de Construção'),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _materialParede,
            decoration: const InputDecoration(
              labelText: 'Material da Parede *',
              prefixIcon: Icon(Icons.home_work),
              border: OutlineInputBorder(),
            ),
            items: [
              'Alvenaria/Tijolo',
              'Madeira',
              'Taipa revestida',
              'Taipa não revestida',
              'Material aproveitado',
              'Palha',
              'Outro'
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            validator: (v) => v == null ? 'Campo obrigatório' : null,
            onChanged: (v) => setState(() => _materialParede = v),
            onSaved: (v) => widget.formData['material_parede'] = v,
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: _materialTelhado,
            decoration: const InputDecoration(
              labelText: 'Material do Telhado *',
              prefixIcon: Icon(Icons.roofing),
              border: OutlineInputBorder(),
            ),
            items: [
              'Laje de concreto',
              'Telha de barro/cimento',
              'Telha de metal',
              'Madeira apropriada',
              'Zinco/chapa metálica',
              'Material aproveitado',
              'Palha',
              'Sem telhado',
              'Outro'
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            validator: (v) => v == null ? 'Campo obrigatório' : null,
            onChanged: (v) => setState(() => _materialTelhado = v),
            onSaved: (v) => widget.formData['material_telhado'] = v,
          ),

          const SizedBox(height: 24),

          // Condição da Habitação
          _buildSectionTitle('3. Condição da Habitação'),
          const SizedBox(height: 16),
          _buildRadioGroup(
            label: 'Como você avalia a condição da moradia? *',
            options: ['Ótima', 'Boa', 'Regular', 'Ruim', 'Péssima'],
            value: _condicaoHabitacao,
            onChanged: (value) {
              setState(() => _condicaoHabitacao = value);
              widget.formData['condicao_habitacao'] = value;
            },
            validator: true,
          ),

          const SizedBox(height: 24),

          // Quantidade de Cômodos
          _buildSectionTitle('4. Estrutura Interna'),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            value: _quantidadeComodos,
            decoration: const InputDecoration(
              labelText: 'Quantidade de Cômodos *',
              prefixIcon: Icon(Icons.meeting_room),
              border: OutlineInputBorder(),
              helperText: 'Incluindo sala, quartos, cozinha, banheiro',
            ),
            items: List.generate(15, (i) => i + 1)
                .map((n) => DropdownMenuItem(value: n, child: Text('$n cômodo${n > 1 ? 's' : ''}')))
                .toList(),
            validator: (v) => v == null ? 'Campo obrigatório' : null,
            onChanged: (v) => setState(() => _quantidadeComodos = v),
            onSaved: (v) => widget.formData['quantidade_comodos'] = v,
          ),

          const SizedBox(height: 24),

          // Observações
          _buildSectionTitle('5. Observações Adicionais'),
          const SizedBox(height: 16),
          TextFormField(
            controller: _observacoesController,
            decoration: const InputDecoration(
              labelText: 'Observações sobre a moradia',
              hintText: 'Detalhes relevantes sobre a estrutura...',
              prefixIcon: Icon(Icons.note),
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            maxLines: 4,
            maxLength: 300,
            textCapitalization: TextCapitalization.sentences,
            onSaved: (v) => widget.formData['observacoes_moradia'] = v?.trim(),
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
              Icon(Icons.house, color: Colors.white, size: 32),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'CARACTERÍSTICAS DA MORADIA',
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
          Text('Etapa 3 de 7', style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
    );
  }

  Widget _buildRadioGroup({
    required String label,
    required List<String> options,
    required String? value,
    required Function(String?) onChanged,
    bool validator = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        ...options.map((option) {
          return RadioListTile<String>(
            title: Text(option),
            value: option,
            groupValue: value,
            onChanged: onChanged,
            dense: true,
            contentPadding: EdgeInsets.zero,
          );
        }).toList(),
        if (validator && value == null)
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8),
            child: Text(
              'Selecione uma opção',
              style: TextStyle(color: Colors.red.shade700, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
