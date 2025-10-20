// lib/models/membro_model.dart
// Modelo de dados para Membro

class Membro {
  final int? idMembro;
  final int idFamilia;
  final String nome;
  final DateTime? dataNascimento;
  final String? relacao;
  final String? ocupacao;
  final String? sexo;
  final String? cor;
  final String? estadoCivil;
  final int? alfabetizado;
  final String? religiao;
  final DateTime? createdAt;
  final String? usuarioResponsavel;

  // Dados relacionados
  final SaudeMembro? saude;
  final List<CriancaCepas>? criancasCepas;

  Membro({
    this.idMembro,
    required this.idFamilia,
    required this.nome,
    this.dataNascimento,
    this.relacao,
    this.ocupacao,
    this.sexo,
    this.cor,
    this.estadoCivil,
    this.alfabetizado,
    this.religiao,
    this.createdAt,
    this.usuarioResponsavel,
    this.saude,
    this.criancasCepas,
  });

  factory Membro.fromJson(Map<String, dynamic> json) {
    return Membro(
      idMembro: json['ID_MEMBRO'] ?? json['id_membro'],
      idFamilia: json['ID_FAMILIA'] ?? json['id_familia'],
      nome: json['NOME'] ?? json['nome'] ?? '',
      dataNascimento: json['DATA_NASCIMENTO'] != null
          ? DateTime.parse(json['DATA_NASCIMENTO'].toString())
          : null,
      relacao: json['RELACAO'] ?? json['relacao'],
      ocupacao: json['OCUPACAO'] ?? json['ocupacao'],
      sexo: json['SEXO'] ?? json['sexo'],
      cor: json['COR'] ?? json['cor'],
      estadoCivil: json['ESTADO_CIVIL'] ?? json['estado_civil'],
      alfabetizado: json['ALFABETIZADO'] ?? json['alfabetizado'],
      religiao: json['RELIGIAO'] ?? json['religiao'],
      createdAt: json['CREATED_AT'] != null
          ? DateTime.parse(json['CREATED_AT'].toString())
          : null,
      usuarioResponsavel:
          json['USUARIO_RESPONSAVEL'] ?? json['usuario_responsavel'],
      saude: json['saude'] != null ? SaudeMembro.fromJson(json['saude']) : null,
      criancasCepas: json['crianca_cepas'] != null
          ? [CriancaCepas.fromJson(json['crianca_cepas'])]
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idMembro != null) 'id_membro': idMembro,
      'id_familia': idFamilia,
      'nome': nome,
      if (dataNascimento != null)
        'data_nascimento': dataNascimento!.toIso8601String().split('T')[0],
      if (relacao != null) 'relacao': relacao,
      if (ocupacao != null) 'ocupacao': ocupacao,
      if (sexo != null) 'sexo': sexo,
      if (cor != null) 'cor': cor,
      if (estadoCivil != null) 'estado_civil': estadoCivil,
      if (alfabetizado != null) 'alfabetizado': alfabetizado,
      if (religiao != null) 'religiao': religiao,
    };
  }

  // Calcular idade
  int? get idade {
    if (dataNascimento == null) return null;
    final hoje = DateTime.now();
    int idade = hoje.year - dataNascimento!.year;
    if (hoje.month < dataNascimento!.month ||
        (hoje.month == dataNascimento!.month &&
            hoje.day < dataNascimento!.day)) {
      idade--;
    }
    return idade;
  }

  // É criança (< 18 anos)
  bool get isCrianca => idade != null && idade! < 18;

  // Está ativo no CEPAS
  bool get isAtivoCepas {
    if (criancasCepas == null || criancasCepas!.isEmpty) return false;
    return criancasCepas!.any((c) => c.dataFim == null);
  }
}

class SaudeMembro {
  final int? idSaude;
  final int idMembro;
  final int? hipertensao;
  final int? diabetes;
  final int? tabagismo;
  final int? etilismo;
  final int? sedentarismo;
  final int? hospitalizacao;
  final int? vacinacaoEmDia;
  final int? cirurgias;
  final int? obesidade;
  final int? gestante;
  final String? outrasCondicoes;

  SaudeMembro({
    this.idSaude,
    required this.idMembro,
    this.hipertensao,
    this.diabetes,
    this.tabagismo,
    this.etilismo,
    this.sedentarismo,
    this.hospitalizacao,
    this.vacinacaoEmDia,
    this.cirurgias,
    this.obesidade,
    this.gestante,
    this.outrasCondicoes,
  });

  factory SaudeMembro.fromJson(Map<String, dynamic> json) {
    return SaudeMembro(
      idSaude: json['ID_SAUDE'] ?? json['id_saude'],
      idMembro: json['ID_MEMBRO'] ?? json['id_membro'],
      hipertensao: json['HIPERTENSAO'] ?? json['hipertensao'],
      diabetes: json['DIABETES'] ?? json['diabetes'],
      tabagismo: json['TABAGISMO'] ?? json['tabagismo'],
      etilismo: json['ETILISMO'] ?? json['etilismo'],
      sedentarismo: json['SEDENTARISMO'] ?? json['sedentarismo'],
      hospitalizacao: json['HOSPITALIZACAO'] ?? json['hospitalizacao'],
      vacinacaoEmDia: json['VACINACAO_EM_DIA'] ?? json['vacinacao_em_dia'],
      cirurgias: json['CIRURGIAS'] ?? json['cirurgias'],
      obesidade: json['OBESIDADE'] ?? json['obesidade'],
      gestante: json['GESTANTE'] ?? json['gestante'],
      outrasCondicoes:
          json['OUTRAS_CONDICOES'] ?? json['outras_condicoes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idSaude != null) 'id_saude': idSaude,
      'id_membro': idMembro,
      if (hipertensao != null) 'hipertensao': hipertensao,
      if (diabetes != null) 'diabetes': diabetes,
      if (tabagismo != null) 'tabagismo': tabagismo,
      if (etilismo != null) 'etilismo': etilismo,
      if (sedentarismo != null) 'sedentarismo': sedentarismo,
      if (hospitalizacao != null) 'hospitalizacao': hospitalizacao,
      if (vacinacaoEmDia != null) 'vacinacao_em_dia': vacinacaoEmDia,
      if (cirurgias != null) 'cirurgias': cirurgias,
      if (obesidade != null) 'obesidade': obesidade,
      if (gestante != null) 'gestante': gestante,
      if (outrasCondicoes != null) 'outras_condicoes': outrasCondicoes,
    };
  }

  // Tem alguma condição de saúde
  bool get temCondicaoSaude {
    return (hipertensao == 1) ||
        (diabetes == 1) ||
        (obesidade == 1) ||
        (gestante == 1);
  }
}

class CriancaCepas {
  final int? idCrianca;
  final int idMembro;
  final DateTime dataInicio;
  final DateTime? dataFim;
  final String? turno;
  final String? atividade;
  final String? observacoes;

  CriancaCepas({
    this.idCrianca,
    required this.idMembro,
    required this.dataInicio,
    this.dataFim,
    this.turno,
    this.atividade,
    this.observacoes,
  });

  factory CriancaCepas.fromJson(Map<String, dynamic> json) {
    return CriancaCepas(
      idCrianca: json['ID_CRIANCA'] ?? json['id_crianca'],
      idMembro: json['ID_MEMBRO'] ?? json['id_membro'],
      dataInicio: DateTime.parse(json['DATA_INICIO'] ?? json['data_inicio']),
      dataFim: json['DATA_FIM'] != null || json['data_fim'] != null
          ? DateTime.parse((json['DATA_FIM'] ?? json['data_fim']).toString())
          : null,
      turno: json['TURNO'] ?? json['turno'],
      atividade: json['ATIVIDADE'] ?? json['atividade'],
      observacoes: json['OBSERVACOES'] ?? json['observacoes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idCrianca != null) 'id_crianca': idCrianca,
      'id_membro': idMembro,
      'data_inicio': dataInicio.toIso8601String().split('T')[0],
      if (dataFim != null)
        'data_fim': dataFim!.toIso8601String().split('T')[0],
      if (turno != null) 'turno': turno,
      if (atividade != null) 'atividade': atividade,
      if (observacoes != null) 'observacoes': observacoes,
    };
  }

  // Está ativo (sem data fim)
  bool get isAtivo => dataFim == null;
}
