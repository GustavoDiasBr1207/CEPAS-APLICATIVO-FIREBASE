// lib/screens/forms/steps/step_4_saneamento.dart
// Etapa 4: Saneamento Básico

import 'package:flutter/material.dart';

class Step4Saneamento extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;

  const Step4Saneamento({Key? key, required this.formKey, required this.formData}) : super(key: key);

  @override
  State<Step4Saneamento> createState() => _Step4SaneamentoState();
}

class _Step4SaneamentoState extends State<Step4Saneamento> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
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
                    Icon(Icons.water_drop, color: Colors.white, size: 32),
                    SizedBox(width: 12),
                    Expanded(child: Text('SANEAMENTO BÁSICO', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
                  ],
                ),
                SizedBox(height: 8),
                Text('Etapa 4 de 7', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Água Encanada *', border: OutlineInputBorder()),
            items: ['Rede geral', 'Poço', 'Cisterna', 'Outro'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onSaved: (v) => widget.formData['agua_encanada'] = v,
            validator: (v) => v == null ? 'Obrigatório' : null,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Fonte de água para beber *', border: OutlineInputBorder()),
            items: ['Filtrada', 'Fervida', 'Mineral', 'Direta da torneira', 'Outro'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onSaved: (v) => widget.formData['bebe_agua'] = v,
            validator: (v) => v == null ? 'Obrigatório' : null,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Destino do lixo *', border: OutlineInputBorder()),
            items: ['Coleta pública', 'Queimado', 'Enterrado', 'Jogado em terreno', 'Outro'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onSaved: (v) => widget.formData['dest_lixo'] = v,
            validator: (v) => v == null ? 'Obrigatório' : null,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Tipo de esgoto *', border: OutlineInputBorder()),
            items: ['Rede geral', 'Fossa séptica', 'Fossa rudimentar', 'Vala', 'Céu aberto', 'Outro'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onSaved: (v) => widget.formData['tipo_esgoto'] = v,
            validator: (v) => v == null ? 'Obrigatório' : null,
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Possui energia elétrica?'),
            value: widget.formData['energia_eletrica'] == 1,
            onChanged: (v) => setState(() => widget.formData['energia_eletrica'] = v ? 1 : 0),
          ),
        ],
      ),
    );
  }
}
