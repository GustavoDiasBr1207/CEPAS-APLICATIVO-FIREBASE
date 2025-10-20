// lib/models/familia_model.dart
// Modelo de dados para Família

class Familia {
  final int? idFamilia;
  final String nomeFamilia;
  final String? migracao;
  final String? estadoOrigem;
  final String? cidadeOrigem;
  final int? recebeBeneficio;
  final int? possuiPlanoSaude;
  final String? convenio;
  final String? observacoes;
  final DateTime? createdAt;
  final String? usuarioResponsavel;

  // Dados relacionados
  final int? totalMembros;
  final String? nomeResponsavel;
  final String? enderecoCompleto;
  final String? statusCepas;
  final String? contato;
  final int? criancasAtivasCepas;

  Familia({
    this.idFamilia,
    required this.nomeFamilia,
    this.migracao,
    this.estadoOrigem,
    this.cidadeOrigem,
    this.recebeBeneficio,
    this.possuiPlanoSaude,
    this.convenio,
    this.observacoes,
    this.createdAt,
    this.usuarioResponsavel,
    this.totalMembros,
    this.nomeResponsavel,
    this.enderecoCompleto,
    this.statusCepas,
    this.contato,
    this.criancasAtivasCepas,
  });

  /// Criar Familia a partir do JSON da API
  factory Familia.fromJson(Map<String, dynamic> json) {
    return Familia(
      idFamilia: json['ID_FAMILIA'],
      nomeFamilia: json['NOME_FAMILIA'] ?? '',
      migracao: json['MIGRACAO'],
      estadoOrigem: json['ESTADO_ORIGEM'],
      cidadeOrigem: json['CIDADE_ORIGEM'],
      recebeBeneficio: json['RECEBE_BENEFICIO'],
      possuiPlanoSaude: json['POSSUI_PLANO_SAUDE'],
      convenio: json['CONVENIO'],
      observacoes: json['OBSERVACOES'],
      createdAt: json['CREATED_AT'] != null
          ? DateTime.parse(json['CREATED_AT'].toString())
          : null,
      usuarioResponsavel: json['USUARIO_RESPONSAVEL'],
      totalMembros: json['TOTAL_MEMBROS'],
      nomeResponsavel: json['NOME_RESPONSAVEL'],
      enderecoCompleto: json['ENDERECO_COMPLETO'],
      statusCepas: json['STATUS_CEPAS'],
      contato: json['CONTATO'],
      criancasAtivasCepas: json['CRIANCAS_ATIVAS_CEPAS'],
    );
  }

  /// Converter Familia para JSON (para enviar à API)
  Map<String, dynamic> toJson() {
    return {
      if (idFamilia != null) 'id_familia': idFamilia,
      'nome_familia': nomeFamilia,
      if (migracao != null) 'migracao': migracao,
      if (estadoOrigem != null) 'estado_origem': estadoOrigem,
      if (cidadeOrigem != null) 'cidade_origem': cidadeOrigem,
      if (recebeBeneficio != null) 'recebe_beneficio': recebeBeneficio,
      if (possuiPlanoSaude != null) 'possui_plano_saude': possuiPlanoSaude,
      if (convenio != null) 'convenio': convenio,
      if (observacoes != null) 'observacoes': observacoes,
    };
  }

  /// Cópia com modificações
  Familia copyWith({
    int? idFamilia,
    String? nomeFamilia,
    String? migracao,
    String? estadoOrigem,
    String? cidadeOrigem,
    int? recebeBeneficio,
    int? possuiPlanoSaude,
    String? convenio,
    String? observacoes,
  }) {
    return Familia(
      idFamilia: idFamilia ?? this.idFamilia,
      nomeFamilia: nomeFamilia ?? this.nomeFamilia,
      migracao: migracao ?? this.migracao,
      estadoOrigem: estadoOrigem ?? this.estadoOrigem,
      cidadeOrigem: cidadeOrigem ?? this.cidadeOrigem,
      recebeBeneficio: recebeBeneficio ?? this.recebeBeneficio,
      possuiPlanoSaude: possuiPlanoSaude ?? this.possuiPlanoSaude,
      convenio: convenio ?? this.convenio,
      observacoes: observacoes ?? this.observacoes,
      createdAt: createdAt,
      usuarioResponsavel: usuarioResponsavel,
      totalMembros: totalMembros,
      nomeResponsavel: nomeResponsavel,
      enderecoCompleto: enderecoCompleto,
      statusCepas: statusCepas,
      contato: contato,
      criancasAtivasCepas: criancasAtivasCepas,
    );
  }
}
