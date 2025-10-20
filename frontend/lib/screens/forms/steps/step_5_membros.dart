// lib/screens/forms/steps/step_5_membros.dart
// Etapa 5: Membros da Família

import 'package:flutter/material.dart';

class Step5Membros extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;

  const Step5Membros({Key? key, required this.formKey, required this.formData}) : super(key: key);

  @override
  State<Step5Membros> createState() => _Step5MembrosState();
}

class _Step5MembrosState extends State<Step5Membros> {
  List<Map<String, dynamic>> get membros => widget.formData['membros'] as List<Map<String, dynamic>>;

  void _adicionarMembro() {
    setState(() {
      membros.add({
        'nome': '',
        'data_nascimento': null,
        'relacao': 'Responsável',
        'sexo': null,
      });
    });
  }

  void _removerMembro(int index) {
    setState(() {
      membros.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.green.shade700,
            child: const Row(
              children: [
                Icon(Icons.people, color: Colors.white, size: 32),
                SizedBox(width: 12),
                Expanded(child: Text('MEMBROS DA FAMÍLIA', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (membros.isEmpty)
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Icon(Icons.person_add, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 16),
                        Text('Nenhum membro cadastrado', style: TextStyle(color: Colors.grey.shade600)),
                        const SizedBox(height: 24),
                      ],
                    ),
                  )
                else
                  ...List.generate(membros.length, (index) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('Membro ${index + 1}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                const Spacer(),
                                if (index > 0)
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _removerMembro(index),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              initialValue: membros[index]['nome'],
                              decoration: const InputDecoration(labelText: 'Nome completo *', border: OutlineInputBorder()),
                              validator: (v) => v == null || v.isEmpty ? 'Obrigatório' : null,
                              onChanged: (v) => membros[index]['nome'] = v,
                            ),
                            const SizedBox(height: 12),
                            DropdownButtonFormField<String>(
                              value: membros[index]['relacao'],
                              decoration: const InputDecoration(labelText: 'Relação *', border: OutlineInputBorder()),
                              items: ['Responsável', 'Cônjuge', 'Filho(a)', 'Neto(a)', 'Pai/Mãe', 'Outro']
                                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                  .toList(),
                              onChanged: (v) => setState(() => membros[index]['relacao'] = v),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    decoration: const InputDecoration(labelText: 'Sexo *', border: OutlineInputBorder()),
                                    items: ['Masculino', 'Feminino', 'Outro'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                                    onChanged: (v) => setState(() => membros[index]['sexo'] = v),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextFormField(
                                    decoration: const InputDecoration(labelText: 'Data Nasc.', border: OutlineInputBorder()),
                                    readOnly: true,
                                    onTap: () async {
                                      final date = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now().subtract(const Duration(days: 365 * 30)),
                                        firstDate: DateTime(1900),
                                        lastDate: DateTime.now(),
                                      );
                                      if (date != null) {
                                        setState(() => membros[index]['data_nascimento'] = date);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ElevatedButton.icon(
                  onPressed: _adicionarMembro,
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar Membro'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
