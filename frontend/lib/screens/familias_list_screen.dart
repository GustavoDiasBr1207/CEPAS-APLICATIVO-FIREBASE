// lib/screens/familias_list_screen.dart
// Tela para listar todas as famílias

import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/familia_model.dart';

class FamiliasListScreen extends StatefulWidget {
  const FamiliasListScreen({Key? key}) : super(key: key);

  @override
  State<FamiliasListScreen> createState() => _FamiliasListScreenState();
}

class _FamiliasListScreenState extends State<FamiliasListScreen> {
  final ApiService _apiService = ApiService();
  List<Familia> _familias = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFamilias();
  }

  Future<void> _loadFamilias() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await _apiService.listarFamilias();
      final data = response['data'] as List<dynamic>?;

      if (data != null) {
        setState(() {
          _familias = data.map((json) => Familia.fromJson(json)).toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _familias = [];
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Erro ao carregar famílias: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('👨‍👩‍👧‍👦 Famílias CEPAS'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadFamilias,
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navegar para tela de cadastro
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cadastro em desenvolvimento')),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Nova Família'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Carregando famílias...'),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 20),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loadFamilias,
                child: const Text('Tentar Novamente'),
              ),
            ],
          ),
        ),
      );
    }

    if (_familias.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inbox, size: 80, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              'Nenhuma família cadastrada',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: Navegar para cadastro
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cadastro em desenvolvimento')),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Cadastrar Primeira Família'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Header com contador
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          color: Colors.green.shade50,
          child: Text(
            '${_familias.length} família(s) cadastrada(s)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.green.shade900,
            ),
          ),
        ),
        
        // Lista
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadFamilias,
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: _familias.length,
              itemBuilder: (context, index) {
                final familia = _familias[index];
                return _buildFamiliaCard(familia);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFamiliaCard(Familia familia) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () {
          if (familia.idFamilia != null) {
            Navigator.pushNamed(
              context,
              '/familia-detail',
              arguments: familia.idFamilia,
            );
          }
        },
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header do card
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      familia.nomeFamilia,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '#${familia.idFamilia}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),

              const Divider(height: 20),

              // Informações
              _buildInfoRow(Icons.person, familia.nomeResponsavel ?? 'Não informado'),
              const SizedBox(height: 8),
              _buildInfoRow(Icons.people, '${familia.totalMembros ?? 0} membros'),
              const SizedBox(height: 8),
              _buildInfoRow(Icons.location_on, familia.enderecoCompleto ?? 'Endereço não informado'),
              const SizedBox(height: 8),
              _buildInfoRow(Icons.phone, familia.contato ?? 'Sem contato'),

              const SizedBox(height: 15),

              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      familia.statusCepas ?? '⭕ Sem crianças',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green.shade900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (familia.createdAt != null)
                    Text(
                      '${familia.createdAt!.day}/${familia.createdAt!.month}/${familia.createdAt!.year}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[800],
            ),
          ),
        ),
      ],
    );
  }
}
