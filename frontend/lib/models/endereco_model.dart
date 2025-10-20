// lib/models/endereco_model.dart
// Modelo 1:1 com Familia

class Endereco {
  final int? idEndereco;
  final int idFamilia;
  final String? logradouro;
  final String? numero;
  final String? complemento;
  final String? bairro;
  final String? cidade;
  final String? estado;
  final String? cep;
  final String? pontoReferencia;

  Endereco({
    this.idEndereco,
    required this.idFamilia,
    this.logradouro,
    this.numero,
    this.complemento,
    this.bairro,
    this.cidade,
    this.estado,
    this.cep,
    this.pontoReferencia,
  });

  factory Endereco.fromJson(Map<String, dynamic> json) {
    return Endereco(
      idEndereco: json['ID_ENDERECO'] ?? json['id_endereco'],
      idFamilia: json['ID_FAMILIA'] ?? json['id_familia'],
      logradouro: json['LOGRADOURO'] ?? json['logradouro'],
      numero: json['NUMERO'] ?? json['numero'],
      complemento: json['COMPLEMENTO'] ?? json['complemento'],
      bairro: json['BAIRRO'] ?? json['bairro'],
      cidade: json['CIDADE'] ?? json['cidade'],
      estado: json['ESTADO'] ?? json['estado'],
      cep: json['CEP'] ?? json['cep'],
      pontoReferencia: json['PONTO_REFERENCIA'] ?? json['ponto_referencia'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idEndereco != null) 'id_endereco': idEndereco,
      'id_familia': idFamilia,
      if (logradouro != null) 'logradouro': logradouro,
      if (numero != null) 'numero': numero,
      if (complemento != null) 'complemento': complemento,
      if (bairro != null) 'bairro': bairro,
      if (cidade != null) 'cidade': cidade,
      if (estado != null) 'estado': estado,
      if (cep != null) 'cep': cep,
      if (pontoReferencia != null) 'ponto_referencia': pontoReferencia,
    };
  }

  // Endereço formatado
  String get enderecoCompleto {
    final partes = <String>[];
    if (logradouro != null) partes.add(logradouro!);
    if (numero != null) partes.add('nº $numero');
    if (bairro != null) partes.add(bairro!);
    if (cidade != null && estado != null) {
      partes.add('$cidade/$estado');
    }
    return partes.join(', ');
  }
}

class Animal {
  final int? idAnimal;
  final int idFamilia;
  final int? temAnimais;
  final int? quantidadeCachorro;
  final int? quantidadeGato;
  final int? quantidadeGalinha;
  final int? quantidadeOutros;
  final String? observacoes;

  Animal({
    this.idAnimal,
    required this.idFamilia,
    this.temAnimais,
    this.quantidadeCachorro,
    this.quantidadeGato,
    this.quantidadeGalinha,
    this.quantidadeOutros,
    this.observacoes,
  });

  factory Animal.fromJson(Map<String, dynamic> json) {
    return Animal(
      idAnimal: json['ID_ANIMAL'] ?? json['id_animal'],
      idFamilia: json['ID_FAMILIA'] ?? json['id_familia'],
      temAnimais: json['TEM_ANIMAIS'] ?? json['tem_animais'],
      quantidadeCachorro:
          json['QUANTIDADE_CACHORRO'] ?? json['quantidade_cachorro'],
      quantidadeGato: json['QUANTIDADE_GATO'] ?? json['quantidade_gato'],
      quantidadeGalinha:
          json['QUANTIDADE_GALINHA'] ?? json['quantidade_galinha'],
      quantidadeOutros: json['QUANTIDADE_OUTROS'] ?? json['quantidade_outros'],
      observacoes: json['OBSERVACOES'] ?? json['observacoes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idAnimal != null) 'id_animal': idAnimal,
      'id_familia': idFamilia,
      if (temAnimais != null) 'tem_animais': temAnimais,
      if (quantidadeCachorro != null) 'quantidade_cachorro': quantidadeCachorro,
      if (quantidadeGato != null) 'quantidade_gato': quantidadeGato,
      if (quantidadeGalinha != null) 'quantidade_galinha': quantidadeGalinha,
      if (quantidadeOutros != null) 'quantidade_outros': quantidadeOutros,
      if (observacoes != null) 'observacoes': observacoes,
    };
  }

  int get totalAnimais {
    return (quantidadeCachorro ?? 0) +
        (quantidadeGato ?? 0) +
        (quantidadeGalinha ?? 0) +
        (quantidadeOutros ?? 0);
  }
}

class EstruturaHabitacao {
  final int? idEstrutura;
  final int idFamilia;
  final String? tipoMoradia;
  final String? materialParede;
  final String? materialTelhado;
  final String? condicaoHabitacao;
  final int? quantidadeComodos;
  final String? observacoes;

  EstruturaHabitacao({
    this.idEstrutura,
    required this.idFamilia,
    this.tipoMoradia,
    this.materialParede,
    this.materialTelhado,
    this.condicaoHabitacao,
    this.quantidadeComodos,
    this.observacoes,
  });

  factory EstruturaHabitacao.fromJson(Map<String, dynamic> json) {
    return EstruturaHabitacao(
      idEstrutura: json['ID_ESTRUTURA'] ?? json['id_estrutura'],
      idFamilia: json['ID_FAMILIA'] ?? json['id_familia'],
      tipoMoradia: json['TIPO_MORADIA'] ?? json['tipo_moradia'],
      materialParede: json['MATERIAL_PAREDE'] ?? json['material_parede'],
      materialTelhado: json['MATERIAL_TELHADO'] ?? json['material_telhado'],
      condicaoHabitacao:
          json['CONDICAO_HABITACAO'] ?? json['condicao_habitacao'],
      quantidadeComodos:
          json['QUANTIDADE_COMODOS'] ?? json['quantidade_comodos'],
      observacoes: json['OBSERVACOES'] ?? json['observacoes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idEstrutura != null) 'id_estrutura': idEstrutura,
      'id_familia': idFamilia,
      if (tipoMoradia != null) 'tipo_moradia': tipoMoradia,
      if (materialParede != null) 'material_parede': materialParede,
      if (materialTelhado != null) 'material_telhado': materialTelhado,
      if (condicaoHabitacao != null) 'condicao_habitacao': condicaoHabitacao,
      if (quantidadeComodos != null) 'quantidade_comodos': quantidadeComodos,
      if (observacoes != null) 'observacoes': observacoes,
    };
  }
}

class RecursoSaneamento {
  final int? idRecurso;
  final int idFamilia;
  final String? aguaEncanada;
  final String? bebeAgua;
  final String? destLixo;
  final String? tipoEsgoto;
  final int? energiaEletrica;

  RecursoSaneamento({
    this.idRecurso,
    required this.idFamilia,
    this.aguaEncanada,
    this.bebeAgua,
    this.destLixo,
    this.tipoEsgoto,
    this.energiaEletrica,
  });

  factory RecursoSaneamento.fromJson(Map<String, dynamic> json) {
    return RecursoSaneamento(
      idRecurso: json['ID_RECURSO'] ?? json['id_recurso'],
      idFamilia: json['ID_FAMILIA'] ?? json['id_familia'],
      aguaEncanada: json['AGUA_ENCANADA'] ?? json['agua_encanada'],
      bebeAgua: json['BEBE_AGUA'] ?? json['bebe_agua'],
      destLixo: json['DEST_LIXO'] ?? json['dest_lixo'],
      tipoEsgoto: json['TIPO_ESGOTO'] ?? json['tipo_esgoto'],
      energiaEletrica: json['ENERGIA_ELETRICA'] ?? json['energia_eletrica'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (idRecurso != null) 'id_recurso': idRecurso,
      'id_familia': idFamilia,
      if (aguaEncanada != null) 'agua_encanada': aguaEncanada,
      if (bebeAgua != null) 'bebe_agua': bebeAgua,
      if (destLixo != null) 'dest_lixo': destLixo,
      if (tipoEsgoto != null) 'tipo_esgoto': tipoEsgoto,
      if (energiaEletrica != null) 'energia_eletrica': energiaEletrica,
    };
  }
}
