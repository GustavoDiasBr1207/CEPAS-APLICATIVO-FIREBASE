// lib/screens/forms/steps/step_6_animais.dart
// Etapa 6: Animais Domésticos

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Step6Animais extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;

  const Step6Animais({Key? key, required this.formKey, required this.formData}) : super(key: key);

  @override
  State<Step6Animais> createState() => _Step6AnimaisState();
}

class _Step6AnimaisState extends State<Step6Animais> {
  bool get temAnimais => widget.formData['tem_animais'] == 1;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.green.shade700, borderRadius: BorderRadius.circular(8)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.pets, color: Colors.white, size: 32),
                    SizedBox(width: 12),
                    Expanded(child: Text('ANIMAIS DOMÉSTICOS', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
                  ],
                ),
                SizedBox(height: 8),
                Text('Etapa 6 de 7', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text('A família possui animais domésticos?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            value: temAnimais,
            onChanged: (v) => setState(() => widget.formData['tem_animais'] = v ? 1 : 0),
          ),
          const SizedBox(height: 24),
          if (temAnimais) ...[
            _buildAnimalCounter('Cachorros', 'quantidade_cachorro', Icons.pets),
            const SizedBox(height: 16),
            _buildAnimalCounter('Gatos', 'quantidade_gato', Icons.catching_pokemon),
            const SizedBox(height: 16),
            _buildAnimalCounter('Galinhas', 'quantidade_galinha', Icons.egg),
            const SizedBox(height: 16),
            _buildAnimalCounter('Outros', 'quantidade_outros', Icons.cruelty_free),
            const SizedBox(height: 24),
            TextFormField(
              initialValue: widget.formData['observacoes_animais'],
              decoration: const InputDecoration(
                labelText: 'Observações sobre os animais',
                hintText: 'Vacinados, cuidados especiais, etc.',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              onSaved: (v) => widget.formData['observacoes_animais'] = v?.trim(),
            ),
          ] else
            Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    Icon(Icons.pets_outlined, size: 80, color: Colors.grey.shade300),
                    const SizedBox(height: 16),
                    Text('Família sem animais domésticos', style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnimalCounter(String label, String key, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 32, color: Colors.green.shade700),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        ),
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: () {
            if ((widget.formData[key] ?? 0) > 0) {
              setState(() => widget.formData[key] = (widget.formData[key] ?? 1) - 1);
            }
          },
        ),
        Container(
          width: 50,
          alignment: Alignment.center,
          child: Text('${widget.formData[key] ?? 0}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          onPressed: () => setState(() => widget.formData[key] = (widget.formData[key] ?? 0) + 1),
        ),
      ],
    );
  }
}
