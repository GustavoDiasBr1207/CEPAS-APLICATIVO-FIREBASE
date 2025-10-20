// lib/screens/forms/familia_form_screen.dart
// Formulário de cadastro multi-etapas estilo recenseamento IBGE

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/api_service.dart';
import 'steps/step_1_identificacao.dart';
import 'steps/step_2_endereco.dart';
import 'steps/step_3_moradia.dart';
import 'steps/step_4_saneamento.dart';
import 'steps/step_5_membros.dart';
import 'steps/step_6_animais.dart';
import 'steps/step_7_revisao.dart';

class FamiliaFormScreen extends StatefulWidget {
  final int? familiaId; // null = novo, != null = edição

  const FamiliaFormScreen({Key? key, this.familiaId}) : super(key: key);

  @override
  State<FamiliaFormScreen> createState() => _FamiliaFormScreenState();
}

class _FamiliaFormScreenState extends State<FamiliaFormScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 7;

  // Dados do formulário (compartilhados entre etapas)
  final Map<String, dynamic> _formData = {
    // Etapa 1: Identificação
    'nome_familia': '',
    'id_area': null,
    'renda': null,
    'programa_social': null,
    'observacoes': '',

    // Etapa 2: Endereço
    'logradouro': '',
    'numero': '',
    'complemento': '',
    'bairro': '',
    'cidade': '',
    'estado': '',
    'cep': '',
    'ponto_referencia': '',

    // Etapa 3: Moradia
    'tipo_moradia': null,
    'material_parede': null,
    'material_telhado': null,
    'condicao_habitacao': null,
    'quantidade_comodos': null,
    'observacoes_moradia': '',

    // Etapa 4: Saneamento
    'agua_encanada': null,
    'bebe_agua': null,
    'dest_lixo': null,
    'tipo_esgoto': null,
    'energia_eletrica': 1,

    // Etapa 5: Membros (lista de membros)
    'membros': <Map<String, dynamic>>[],

    // Etapa 6: Animais
    'tem_animais': 0,
    'quantidade_cachorro': 0,
    'quantidade_gato': 0,
    'quantidade_galinha': 0,
    'quantidade_outros': 0,
    'observacoes_animais': '',
  };

  final List<GlobalKey<FormState>> _formKeys = List.generate(
    7,
    (index) => GlobalKey<FormState>(),
  );

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.familiaId != null) {
      _loadFamiliaData();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadFamiliaData() async {
    // TODO: Carregar dados para edição
    setState(() => _isLoading = true);
    try {
      // Carregar família existente
      final apiService = ApiService();
      final familiaData = await apiService.getFamilia(widget.familiaId!);
      
      setState(() {
        // Preencher _formData com dados existentes
        _formData['nome_familia'] = familiaData['NOME_FAMILIA'] ?? '';
        _formData['renda'] = familiaData['RENDA'];
        // ... outros campos
      });
    } catch (e) {
      _showError('Erro ao carregar dados: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _nextStep() {
    // Validar formulário da etapa atual
    if (_formKeys[_currentStep].currentState?.validate() ?? false) {
      _formKeys[_currentStep].currentState?.save();
      
      if (_currentStep < _totalSteps - 1) {
        setState(() => _currentStep++);
        _pageController.animateToPage(
          _currentStep,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _submitForm() async {
    if (!(_formKeys[_currentStep].currentState?.validate() ?? false)) {
      return;
    }

    _formKeys[_currentStep].currentState?.save();

    setState(() => _isLoading = true);

    try {
      final apiService = ApiService();
      
      // Enviar dados completos
      final response = await apiService.createFamiliaCompleta(_formData);

      if (response['success']) {
        _showSuccess();
      } else {
        _showError(response['message'] ?? 'Erro ao salvar');
      }
    } catch (e) {
      _showError('Erro: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 64),
        title: const Text('Cadastro Concluído!'),
        content: const Text(
          'Família cadastrada com sucesso no sistema CEPAS.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Fecha dialog
              Navigator.of(context).pop(); // Volta para lista
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Carregando...')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.familiaId == null 
            ? 'Cadastro de Família' 
            : 'Editar Família',
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Barra de progresso (estilo IBGE)
          _buildProgressBar(),
          
          // Conteúdo da etapa atual
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(), // Só navega por botões
              onPageChanged: (index) {
                setState(() => _currentStep = index);
              },
              children: [
                Step1Identificacao(
                  formKey: _formKeys[0],
                  formData: _formData,
                ),
                Step2Endereco(
                  formKey: _formKeys[1],
                  formData: _formData,
                ),
                Step3Moradia(
                  formKey: _formKeys[2],
                  formData: _formData,
                ),
                Step4Saneamento(
                  formKey: _formKeys[3],
                  formData: _formData,
                ),
                Step5Membros(
                  formKey: _formKeys[4],
                  formData: _formData,
                ),
                Step6Animais(
                  formKey: _formKeys[5],
                  formData: _formData,
                ),
                Step7Revisao(
                  formKey: _formKeys[6],
                  formData: _formData,
                ),
              ],
            ),
          ),
          
          // Botões de navegação
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.green.shade50,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Indicador textual
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Etapa ${_currentStep + 1} de $_totalSteps',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade900,
                ),
              ),
              Text(
                _getStepTitle(_currentStep),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.green.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Barra de progresso visual
          Row(
            children: List.generate(_totalSteps, (index) {
              final isCompleted = index < _currentStep;
              final isCurrent = index == _currentStep;
              
              return Expanded(
                child: Container(
                  height: 8,
                  margin: EdgeInsets.only(
                    right: index < _totalSteps - 1 ? 4 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: isCompleted || isCurrent
                        ? Colors.green
                        : Colors.green.shade200,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          
          // Mini labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_totalSteps, (index) {
              return Expanded(
                child: Text(
                  _getStepShortTitle(index),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    color: index <= _currentStep
                        ? Colors.green.shade900
                        : Colors.grey,
                    fontWeight:
                        index == _currentStep ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Botão Voltar
            if (_currentStep > 0)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _previousStep,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Voltar'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            
            if (_currentStep > 0) const SizedBox(width: 12),
            
            // Botão Avançar/Finalizar
            Expanded(
              flex: _currentStep == 0 ? 1 : 1,
              child: ElevatedButton.icon(
                onPressed: _currentStep < _totalSteps - 1
                    ? _nextStep
                    : _submitForm,
                icon: Icon(
                  _currentStep < _totalSteps - 1
                      ? Icons.arrow_forward
                      : Icons.check,
                ),
                label: Text(
                  _currentStep < _totalSteps - 1
                      ? 'Avançar'
                      : 'Finalizar Cadastro',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 0:
        return 'Identificação da Família';
      case 1:
        return 'Endereço Residencial';
      case 2:
        return 'Características da Moradia';
      case 3:
        return 'Saneamento Básico';
      case 4:
        return 'Membros da Família';
      case 5:
        return 'Animais Domésticos';
      case 6:
        return 'Revisão e Confirmação';
      default:
        return '';
    }
  }

  String _getStepShortTitle(int step) {
    switch (step) {
      case 0:
        return 'Família';
      case 1:
        return 'Endereço';
      case 2:
        return 'Moradia';
      case 3:
        return 'Saneamento';
      case 4:
        return 'Membros';
      case 5:
        return 'Animais';
      case 6:
        return 'Revisão';
      default:
        return '';
    }
  }
}
