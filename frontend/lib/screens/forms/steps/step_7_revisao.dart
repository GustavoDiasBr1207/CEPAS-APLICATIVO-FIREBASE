// lib/screens/forms/steps/step_7_revisao.dart
// Etapa 7: Revisão e Confirmação

import 'package:flutter/material.dart';

class Step7Revisao extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final Map<String, dynamic> formData;
  final Function(int) onEditStep;

  const Step7Revisao({Key? key, required this.formKey, required this.formData, required this.onEditStep}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.blue.shade700, borderRadius: BorderRadius.circular(8)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.check_circle_outline, color: Colors.white, size: 32),
                    SizedBox(width: 12),
                    Expanded(child: Text('REVISÃO DOS DADOS', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
                  ],
                ),
                SizedBox(height: 8),
                Text('Etapa 7 de 7 - Revise todas as informações antes de finalizar', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(context, '1. IDENTIFICAÇÃO', 0, [
            _buildItem('Nome da Família', formData['nome_familia']),
            _buildItem('Área de Atuação', formData['area_atuacao']),
            _buildItem('Renda Familiar', formData['renda_familiar'] != null ? 'R\$ ${formData['renda_familiar']}' : null),
            _buildItem('Programas Sociais', formData['programas_sociais']),
            _buildItem('Observações', formData['observacoes']),
          ]),
          const SizedBox(height: 16),
          _buildSection(context, '2. ENDEREÇO', 1, [
            _buildItem('CEP', formData['cep']),
            _buildItem('Logradouro', formData['logradouro']),
            _buildItem('Número', formData['numero']),
            _buildItem('Complemento', formData['complemento']),
            _buildItem('Bairro', formData['bairro']),
            _buildItem('Cidade', formData['cidade']),
            _buildItem('UF', formData['uf']),
            _buildItem('Ponto de Referência', formData['ponto_referencia']),
          ]),
          const SizedBox(height: 16),
          _buildSection(context, '3. MORADIA', 2, [
            _buildItem('Tipo de Moradia', formData['tipo_moradia']),
            _buildItem('Material das Paredes', formData['material_paredes']),
            _buildItem('Material do Telhado', formData['material_telhado']),
            _buildItem('Condição da Moradia', formData['condicao_moradia']),
            _buildItem('Número de Cômodos', formData['numero_comodos']?.toString()),
            _buildItem('Observações', formData['observacoes_moradia']),
          ]),
          const SizedBox(height: 16),
          _buildSection(context, '4. SANEAMENTO BÁSICO', 3, [
            _buildItem('Fonte de Água', formData['fonte_agua']),
            _buildItem('Água Potável', formData['agua_potavel']),
            _buildItem('Destino do Lixo', formData['destino_lixo']),
            _buildItem('Tipo de Esgoto', formData['tipo_esgoto']),
            _buildItem('Energia Elétrica', (formData['energia_eletrica'] ?? false) ? 'Sim' : 'Não'),
          ]),
          const SizedBox(height: 16),
          _buildSection(context, '5. MEMBROS DA FAMÍLIA', 4, [
            if ((formData['membros'] as List?)?.isNotEmpty ?? false)
              ...(formData['membros'] as List).asMap().entries.map((e) {
                final membro = e.value as Map<String, dynamic>;
                return _buildItem('Membro ${e.key + 1}', '${membro['nome']} - ${membro['relacao_responsavel']} - ${membro['sexo']}');
              }).toList()
            else
              _buildItem('Membros', 'Nenhum membro cadastrado'),
          ]),
          const SizedBox(height: 16),
          _buildSection(context, '6. ANIMAIS DOMÉSTICOS', 5, [
            _buildItem('Possui Animais', (formData['tem_animais'] == 1) ? 'Sim' : 'Não'),
            if (formData['tem_animais'] == 1) ...[
              _buildItem('Cachorros', formData['quantidade_cachorro']?.toString() ?? '0'),
              _buildItem('Gatos', formData['quantidade_gato']?.toString() ?? '0'),
              _buildItem('Galinhas', formData['quantidade_galinha']?.toString() ?? '0'),
              _buildItem('Outros', formData['quantidade_outros']?.toString() ?? '0'),
              _buildItem('Observações', formData['observacoes_animais']),
            ],
          ]),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.amber.shade50, border: Border.all(color: Colors.amber.shade700), borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.amber.shade700, size: 32),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Revise todos os dados cuidadosamente. Após finalizar, o cadastro será enviado para análise.', style: TextStyle(fontSize: 14)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FormField<bool>(
            initialValue: formData['confirma_revisao'] ?? false,
            validator: (v) => (v == true) ? null : 'Você precisa confirmar que os dados estão corretos',
            builder: (state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckboxListTile(
                    title: const Text('Confirmo que todas as informações estão corretas', style: TextStyle(fontWeight: FontWeight.bold)),
                    value: state.value,
                    onChanged: (v) {
                      state.didChange(v);
                      formData['confirma_revisao'] = v;
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  if (state.hasError) Padding(padding: const EdgeInsets.only(left: 16, top: 8), child: Text(state.errorText!, style: TextStyle(color: Colors.red.shade700, fontSize: 12))),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, int stepIndex, List<Widget> items) {
    return Card(
      elevation: 2,
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade700,
          child: Text('${stepIndex + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        trailing: TextButton.icon(
          icon: const Icon(Icons.edit, size: 18),
          label: const Text('Editar'),
          onPressed: () => onEditStep(stepIndex),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: items),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 140, child: Text('$label:', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey.shade700))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
