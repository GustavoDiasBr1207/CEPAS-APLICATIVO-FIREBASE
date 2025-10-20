// lib/models/entrevista_model.dart

class Monitor {
  final int? idMonitor;
  final String nome;
  final String? email;
  final String? telefone;
  final String? cpf;
  final DateTime? createdAt;

  Monitor({
    this.idMonitor,
    required this.nome,
    this.email,
    this.telefone,
    this.cpf,
    this.createdAt,
  });

  factory Monitor.fromJson(Map<String, dynamic> json) {
    return Monitor(
      idMonitor: json['ID_MONITOR'] ?? json['id_monitor'],
      nome: json['NOME'] ?? json['nome'] ?? '',
      email: json['EMAIL'] ?? json['email'],
      telefone: json['TELEFONE'] ?? json['telefone'],
      cpf: json['CPF'] ?? json['cpf'],
      createdAt: json['CREATED_AT'] != null
          ? DateTime.parse(json['CREATED_AT'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idMonitor != null) 'id_monitor': idMonitor,
      'nome': nome,
      if (email != null) 'email': email,
      if (telefone != null) 'telefone': telefone,
      if (cpf != null) 'cpf': cpf,
    };
  }
}

class Area {
  final int? idArea;
  final String nome;
  final String? descricao;
  final DateTime? createdAt;

  Area({
    this.idArea,
    required this.nome,
    this.descricao,
    this.createdAt,
  });

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(
      idArea: json['ID_AREA'] ?? json['id_area'],
      nome: json['NOME'] ?? json['nome'] ?? '',
      descricao: json['DESCRICAO'] ?? json['descricao'],
      createdAt: json['CREATED_AT'] != null
          ? DateTime.parse(json['CREATED_AT'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idArea != null) 'id_area': idArea,
      'nome': nome,
      if (descricao != null) 'descricao': descricao,
    };
  }
}

class Entrevista {
  final int? idEntrevista;
  final int idFamilia;
  final DateTime dataEntrevista;
  final String? observacoes;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? usuarioResponsavel;

  // Relação N:N com monitores
  final List<Monitor>? monitores;

  Entrevista({
    this.idEntrevista,
    required this.idFamilia,
    required this.dataEntrevista,
    this.observacoes,
    this.createdAt,
    this.updatedAt,
    this.usuarioResponsavel,
    this.monitores,
  });

  factory Entrevista.fromJson(Map<String, dynamic> json) {
    return Entrevista(
      idEntrevista: json['ID_ENTREVISTA'] ?? json['id_entrevista'],
      idFamilia: json['ID_FAMILIA'] ?? json['id_familia'],
      dataEntrevista:
          DateTime.parse(json['DATA_ENTREVISTA'] ?? json['data_entrevista']),
      observacoes: json['OBSERVACOES'] ?? json['observacoes'],
      createdAt: json['CREATED_AT'] != null
          ? DateTime.parse(json['CREATED_AT'].toString())
          : null,
      updatedAt: json['UPDATED_AT'] != null
          ? DateTime.parse(json['UPDATED_AT'].toString())
          : null,
      usuarioResponsavel:
          json['USUARIO_RESPONSAVEL'] ?? json['usuario_responsavel'],
      monitores: json['monitores'] != null
          ? (json['monitores'] as List)
              .map((m) => Monitor.fromJson(m))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idEntrevista != null) 'id_entrevista': idEntrevista,
      'id_familia': idFamilia,
      'data_entrevista': dataEntrevista.toIso8601String().split('T')[0],
      if (observacoes != null) 'observacoes': observacoes,
      if (usuarioResponsavel != null)
        'usuario_responsavel': usuarioResponsavel,
    };
  }
}
