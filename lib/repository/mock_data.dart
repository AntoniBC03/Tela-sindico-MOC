// lib/repository/mock_data.dart
// Mocks unificados para todas as telas. Sem acentos em identificadores.

// ----------------------------------
// Tipos simples (quando necessário)
// ----------------------------------
class Vaga {
  final String codigo;
  final String apto;
  final String bloco;
  final String status; // Livre | Ocupada | Reservada
  const Vaga(this.codigo, this.apto, this.bloco, this.status);
}

class Visitante {
  final String nome;
  final String apartamento;
  final DateTime entrada;
  final DateTime? saida;
  const Visitante(this.nome, this.apartamento, this.entrada, {this.saida});
}

class Documento {
  final String nome;
  final String tamanho;
  final DateTime dataUpload;
  const Documento(this.nome, this.tamanho, this.dataUpload);
}

class Encomenda {
  final String apto;
  final String morador;
  final DateTime hora;
  final String status;
  const Encomenda(this.apto, this.morador, this.hora, this.status);
}

// ----------------------------------
// Dashboard / Cards de resumo
// ----------------------------------
final List<Map<String, dynamic>> mockAprovacoes = [
  {
    'titulo': 'Reparo de portao',
    'autor': 'Ana Santos',
    'criadoEm': DateTime(2024, 10, 1, 11, 30),
    'status': 'Aprovado'
  },
  {
    'titulo': 'Troca de fechadura',
    'autor': 'Marcela',
    'criadoEm': DateTime(2024, 10, 3, 9, 10),
    'status': 'Em analise'
  },
  {
    'titulo': 'Pintura de parede',
    'autor': 'Pedro',
    'criadoEm': DateTime(2024, 10, 4, 15, 5),
    'status': 'Reprovado'
  },
];

final List<Map<String, dynamic>> mockChamados = [
  {
    'titulo': 'Vazamento no banheiro',
    'apto': 'Apt 203',
    'data': DateTime(2024, 10, 5),
    'status': 'Pendente'
  },
  {
    'titulo': 'Lampada queimada no corredor',
    'apto': 'Apt 305',
    'data': DateTime(2024, 10, 6),
    'status': 'Em andamento'
  },
  {
    'titulo': 'Barulho excessivo',
    'apto': 'Apt 102',
    'data': DateTime(2024, 10, 6),
    'status': 'Aberto'
  },
];

final List<Map<String, dynamic>> mockAssembleias = [
  {
    'titulo': 'Assembleia Ordinaria 2024',
    'data': DateTime(2024, 11, 20, 19, 30),
    'inscritos': 45,
    'status': 'Agendada'
  },
  {
    'titulo': 'Assembleia Extraordinaria - Obra',
    'data': DateTime(2024, 8, 10, 19, 30),
    'inscritos': 38,
    'status': 'Realizada'
  },
];

// ----------------------------------
// Regras / Areas / Facilities
// ----------------------------------
final List<Map<String, dynamic>> mockAreas = [
  {'nome': 'Churrasqueira', 'capacidade': 15, 'status': 'Disponivel'},
  {'nome': 'Salao de Festas', 'capacidade': 60, 'status': 'Ocupado'},
  {'nome': 'Quadra Poliesportiva', 'capacidade': 20, 'status': 'Disponivel'},
  {'nome': 'Piscina', 'capacidade': 30, 'status': 'Manutencao'},
];

final List<Map<String, dynamic>> mockFacilities = [
  {
    'titulo': 'Manutencao Elevadores',
    'prestador': 'TechLift',
    'contato': '(11) 99999-0000',
    'proximaVisita': DateTime(2024, 10, 25)
  },
  {
    'titulo': 'Limpeza Geral',
    'prestador': 'CleanPro',
    'contato': '(11) 98888-1111',
    'proximaVisita': DateTime(2024, 10, 24)
  },
  {
    'titulo': 'Jardinagem',
    'prestador': 'Verde Mais',
    'contato': '(11) 97777-2222',
    'proximaVisita': DateTime(2024, 10, 26)
  },
];

// ----------------------------------
// Avisos / Comunicados / Campanhas
// ----------------------------------
final List<Map<String, dynamic>> mockAvisos = [
  {
    'titulo': 'Manutencao da piscina',
    'publicadoEm': DateTime(2024, 9, 20),
    'visualizacoes': 62
  },
  {
    'titulo': 'Reuniao de condominio',
    'publicadoEm': DateTime(2024, 9, 18),
    'visualizacoes': 104
  },
  {
    'titulo': 'Coleta de lixo especial',
    'publicadoEm': DateTime(2024, 9, 15),
    'visualizacoes': 58
  },
];

// ----------------------------------
// Bens patrimoniais
// ----------------------------------
final List<Map<String, dynamic>> mockBens = [
  {'nome': 'Gerador de emergencia', 'estado': 'Bom', 'patrimonio': 'ST-100000'},
  {'nome': 'Cortador de grama', 'estado': 'Regular', 'patrimonio': 'ST-210008'},
  {'nome': 'Sistema de cameras', 'estado': 'Otimo', 'patrimonio': 'ST-150020'},
];

// ----------------------------------
// Diretoria / Administracao / Financeiro
// ----------------------------------
final List<Map<String, dynamic>> mockDiretiva = [
  {'nome': 'Carlos Silva', 'cargo': 'Sindico', 'contato': '(11) 99999-1234'},
  {'nome': 'Ana Paula', 'cargo': 'Sub-sindica', 'contato': '(11) 98888-1234'},
  {
    'nome': 'Roberto Costa',
    'cargo': 'Conselheiro',
    'contato': '(11) 97777-1234'
  },
];

// ----------------------------------
// Documentos
// ----------------------------------
final List<Documento> mockDocs = [
  Documento('Convencao do Condominio', '2.5 MB', DateTime(2024, 1, 10)),
  Documento('Regimento Interno', '1.1 MB', DateTime(2024, 2, 5)),
  Documento('Ata Assembleia 2024', '850 KB', DateTime(2024, 3, 12)),
];

// ----------------------------------
// Encomendas / Vagas / Visitantes / Ramais
// ----------------------------------
final List<Encomenda> mockEncomendas = [
  Encomenda('Apto 201', 'Maria Silva', DateTime(2024, 3, 18, 9, 45),
      'Aguardando retirada'),
  Encomenda('Apto 305', 'Joao Santos', DateTime(2024, 3, 19, 16, 20),
      'Aguardando retirada'),
  Encomenda('Apto 102', 'Ana Costa', DateTime(2024, 3, 20, 10, 15),
      'Aguardando retirada'),
];

final List<Vaga> mockVagas = [
  Vaga('G01', 'Apto 101', 'A', 'Livre'),
  Vaga('G02', 'Apto 102', 'B', 'Reservada'),
  Vaga('G03', '—', 'C', 'Livre'),
  Vaga('G04', 'Apto 201 - Bl C/02', 'C', 'Ocupada'),
];

final List<Visitante> mockVisitantes = [
  Visitante('Ricardo Alves', 'Apto 201', DateTime(2024, 3, 20, 18, 30),
      saida: DateTime(2024, 3, 20, 19, 30)),
  Visitante('Fernanda Lima', 'Apto 203', DateTime(2024, 3, 20, 8, 15),
      saida: DateTime(2024, 3, 20, 12, 0)),
  Visitante('Paulo Santos', 'Apto 102', DateTime(2024, 3, 20, 14, 40)),
];

final List<Map<String, String>> mockRamais = [
  {'setor': 'Portaria Principal', 'ramal': '100'},
  {'setor': 'Portaria Garagem', 'ramal': '101'},
  {'setor': 'Zelador', 'ramal': '150'},
];

// ----------------------------------
// Servicos / Terceirizados / Unidades / WiFi
// ----------------------------------
final List<Map<String, String>> mockServicos = [
  {
    'prestador': 'Encanador',
    'nome': 'Joao',
    'fone': '(11) 98765-4321',
    'esp': 'Hidraulica'
  },
  {
    'prestador': 'Eletricista',
    'nome': 'Carlos',
    'fone': '(11) 97654-3210',
    'esp': 'Eletrica'
  },
  {
    'prestador': 'Pintor',
    'nome': 'Roberto',
    'fone': '(11) 96543-2109',
    'esp': 'Pintura'
  },
];

final List<Map<String, String>> mockTerceirizados = [
  {'nome': 'Pedro Silva', 'funcao': 'Zelador', 'turno': 'Diurno'},
  {'nome': 'Maria Santos', 'funcao': 'Limpeza', 'turno': 'Tarde'},
  {'nome': 'Ana Paula', 'funcao': 'Portaria', 'turno': 'Noturno'},
];

final List<Map<String, dynamic>> mockUnidades = [
  {
    'apto': '101',
    'responsavel': 'Carlos Silva',
    'status': 'Ocupado',
    'moradores': 2
  },
  {
    'apto': '102',
    'responsavel': 'Maria Souza',
    'status': 'Desocupado',
    'moradores': 0
  },
  {
    'apto': '201',
    'responsavel': 'Ana Paula',
    'status': 'Ocupado',
    'moradores': 3
  },
];

final Map<String, Map<String, String>> mockWifi = {
  'principal': {'ssid': 'Condominio_NetSecure', 'senha': '********'},
  'visitantes': {'ssid': 'Condominio_Guest', 'senha': '********'},
};
