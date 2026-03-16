/// Sistema de dados mockados para desenvolvimento.
///
/// Fornece dados realistas em português brasileiro para todas as features do app.
class MockData {
  /// Lista de médicos mockados com diversas especialidades.
  static final List<Map<String, dynamic>> medicos = [
    // Cardiologia
    {
      'id': '1',
      'nome': 'Dr. Ricardo Mendes',
      'especialidade': 'Cardiologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      'avaliacao': 4.9,
      'bio':
          'Cardiologista intervencionista com especialização em cateterismo cardíaco e tratamento de arritmias. Atendimento focado em prevenção cardiovascular.',
      'formacao': 'CRM 45678/SP - Faculdade de Medicina da USP',
      'experiencia': '22 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00', '15:00'],
      'precoConsulta': 450.0,
      'telefone': '(11) 3456-7890',
      'endereco': 'Av. Paulista, 1000 - Bela Vista, São Paulo - SP',
    },
    {
      'id': '2',
      'nome': 'Dra. Fernanda Alves',
      'especialidade': 'Cardiologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/44.jpg',
      'avaliacao': 4.8,
      'bio':
          'Especialista em cardiologia clínica e ecocardiografia. Foco em hipertensão arterial e insuficiência cardíaca.',
      'formacao': 'CRM 56789/SP - UNIFESP',
      'experiencia': '15 anos',
      'horariosDisponiveis': ['09:00', '10:00', '11:00', '15:00', '16:00'],
      'precoConsulta': 420.0,
      'telefone': '(11) 3456-7891',
      'endereco': 'Rua Augusta, 500 - Consolação, São Paulo - SP',
    },
    // Ortopedia
    {
      'id': '3',
      'nome': 'Dr. Paulo Henrique Costa',
      'especialidade': 'Ortopedista',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/45.jpg',
      'avaliacao': 4.7,
      'bio':
          'Ortopedista especializado em cirurgia de joelho e medicina esportiva. Atende atletas profissionais e amadores.',
      'formacao': 'CRM 67890/SP - Santa Casa de São Paulo',
      'experiencia': '18 anos',
      'horariosDisponiveis': ['08:00', '09:00', '13:00', '14:00', '15:00'],
      'precoConsulta': 480.0,
      'telefone': '(11) 3456-7892',
      'endereco': 'Av. Brigadeiro Luís Antônio, 2000 - Jardim Paulista, São Paulo - SP',
    },
    {
      'id': '4',
      'nome': 'Dra. Juliana Ribeiro',
      'especialidade': 'Ortopedista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/65.jpg',
      'avaliacao': 4.9,
      'bio':
          'Ortopedista pediátrica especializada em deformidades congênitas e escoliose. Tratamento conservador e cirúrgico.',
      'formacao': 'CRM 78901/SP - USP',
      'experiencia': '12 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00'],
      'precoConsulta': 400.0,
      'telefone': '(11) 3456-7893',
      'endereco': 'Rua Oscar Freire, 1500 - Pinheiros, São Paulo - SP',
    },
    // Dermatologia
    {
      'id': '5',
      'nome': 'Dra. Mariana Santos',
      'especialidade': 'Dermatologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/68.jpg',
      'avaliacao': 5.0,
      'bio':
          'Dermatologista clínica e estética. Especialista em tratamento de acne, melasma e procedimentos a laser.',
      'formacao': 'CRM 89012/SP - UNIFESP',
      'experiencia': '10 anos',
      'horariosDisponiveis': ['09:00', '10:00', '11:00', '15:00', '16:00', '17:00'],
      'precoConsulta': 380.0,
      'telefone': '(11) 3456-7894',
      'endereco': 'Av. Faria Lima, 3000 - Itaim Bibi, São Paulo - SP',
    },
    {
      'id': '6',
      'nome': 'Dr. André Oliveira',
      'especialidade': 'Dermatologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/52.jpg',
      'avaliacao': 4.8,
      'bio':
          'Dermatologista especializado em cirurgia dermatológica e tratamento de câncer de pele. Membro da SBD.',
      'formacao': 'CRM 90123/SP - USP',
      'experiencia': '16 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00', '15:00'],
      'precoConsulta': 420.0,
      'telefone': '(11) 3456-7895',
      'endereco': 'Rua dos Pinheiros, 800 - Pinheiros, São Paulo - SP',
    },
    // Pediatria
    {
      'id': '7',
      'nome': 'Dra. Carolina Ferreira',
      'especialidade': 'Pediatra',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/72.jpg',
      'avaliacao': 4.9,
      'bio':
          'Pediatra com foco em puericultura e desenvolvimento infantil. Atendimento humanizado para bebês, crianças e adolescentes.',
      'formacao': 'CRM 01234/SP - UNICAMP',
      'experiencia': '14 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '11:00', '14:00', '15:00'],
      'precoConsulta': 320.0,
      'telefone': '(11) 3456-7896',
      'endereco': 'Rua Haddock Lobo, 600 - Cerqueira César, São Paulo - SP',
    },
    {
      'id': '8',
      'nome': 'Dr. Marcos Vieira',
      'especialidade': 'Pediatra',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/59.jpg',
      'avaliacao': 4.7,
      'bio':
          'Pediatra especializado em neonatologia e cuidados intensivos pediátricos. Atende recém-nascidos e prematuros.',
      'formacao': 'CRM 12345/SP - USP',
      'experiencia': '20 anos',
      'horariosDisponiveis': ['08:00', '09:00', '13:00', '14:00'],
      'precoConsulta': 380.0,
      'telefone': '(11) 3456-7897',
      'endereco': 'Av. Rebouças, 1200 - Pinheiros, São Paulo - SP',
    },
    // Ginecologia e Obstetrícia
    {
      'id': '9',
      'nome': 'Dra. Beatriz Lima',
      'especialidade': 'Ginecologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/79.jpg',
      'avaliacao': 4.9,
      'bio':
          'Ginecologista e obstetra especializada em gestação de alto risco e parto humanizado. Acompanhamento pré-natal completo.',
      'formacao': 'CRM 23456/SP - UNIFESP',
      'experiencia': '17 anos',
      'horariosDisponiveis': ['09:00', '10:00', '11:00', '14:00', '15:00', '16:00'],
      'precoConsulta': 400.0,
      'telefone': '(11) 3456-7898',
      'endereco': 'Rua Pamplona, 1000 - Jardim Paulista, São Paulo - SP',
    },
    {
      'id': '10',
      'nome': 'Dra. Patrícia Rodrigues',
      'especialidade': 'Ginecologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/81.jpg',
      'avaliacao': 4.8,
      'bio':
          'Ginecologista especializada em endometriose, SOP e climatério. Atendimento focado na saúde integral da mulher.',
      'formacao': 'CRM 34567/SP - USP',
      'experiencia': '13 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '15:00', '16:00'],
      'precoConsulta': 380.0,
      'telefone': '(11) 3456-7899',
      'endereco': 'Av. Paulista, 2000 - Bela Vista, São Paulo - SP',
    },
    // Psiquiatria
    {
      'id': '11',
      'nome': 'Dr. Carlos Eduardo Santos',
      'especialidade': 'Psiquiatra',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/63.jpg',
      'avaliacao': 4.9,
      'bio':
          'Psiquiatra com foco em transtornos de ansiedade, depressão e transtorno bipolar. Atendimento humanizado e baseado em evidências.',
      'formacao': 'CRM 45678/SP - UNIFESP',
      'experiencia': '15 anos',
      'horariosDisponiveis': ['08:00', '09:00', '13:00', '14:00', '15:00'],
      'precoConsulta': 350.0,
      'telefone': '(11) 3456-7800',
      'endereco': 'Rua Augusta, 1500 - Consolação, São Paulo - SP',
    },
    {
      'id': '12',
      'nome': 'Dra. Camila Souza',
      'especialidade': 'Psiquiatra',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/85.jpg',
      'avaliacao': 4.8,
      'bio':
          'Psiquiatra infantil especializada em TDAH, autismo e transtornos do desenvolvimento. Abordagem multidisciplinar.',
      'formacao': 'CRM 56789/SP - USP',
      'experiencia': '10 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00', '15:00'],
      'precoConsulta': 380.0,
      'telefone': '(11) 3456-7801',
      'endereco': 'Rua Oscar Freire, 2000 - Pinheiros, São Paulo - SP',
    },
    // Psicologia
    {
      'id': '13',
      'nome': 'Dra. Ana Paula Silva',
      'especialidade': 'Psicóloga',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/90.jpg',
      'avaliacao': 4.8,
      'bio':
          'Psicóloga clínica com abordagem cognitivo-comportamental. Especialista em ansiedade, depressão e desenvolvimento pessoal.',
      'formacao': 'CRP 06/123456 - PUC-SP',
      'experiencia': '12 anos',
      'horariosDisponiveis': ['09:00', '10:00', '11:00', '15:00', '16:00', '17:00'],
      'precoConsulta': 220.0,
      'telefone': '(11) 3456-7802',
      'endereco': 'Av. Brigadeiro Faria Lima, 1500 - Jardim Paulistano, São Paulo - SP',
    },
    {
      'id': '14',
      'nome': 'Dr. Roberto Almeida',
      'especialidade': 'Psicólogo',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/71.jpg',
      'avaliacao': 4.7,
      'bio':
          'Psicólogo com abordagem psicanalítica. Atende adultos e adolescentes em processo de autoconhecimento e elaboração de conflitos.',
      'formacao': 'CRP 06/234567 - USP',
      'experiencia': '18 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00', '15:00'],
      'precoConsulta': 250.0,
      'telefone': '(11) 3456-7803',
      'endereco': 'Rua dos Pinheiros, 1200 - Pinheiros, São Paulo - SP',
    },
    // Endocrinologia
    {
      'id': '15',
      'nome': 'Dra. Luciana Martins',
      'especialidade': 'Endocrinologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/95.jpg',
      'avaliacao': 4.9,
      'bio':
          'Endocrinologista especializada em diabetes, tireoide e obesidade. Tratamento personalizado com foco em qualidade de vida.',
      'formacao': 'CRM 67890/SP - UNIFESP',
      'experiencia': '14 anos',
      'horariosDisponiveis': ['09:00', '10:00', '11:00', '14:00', '15:00'],
      'precoConsulta': 390.0,
      'telefone': '(11) 3456-7804',
      'endereco': 'Av. Paulista, 1500 - Bela Vista, São Paulo - SP',
    },
    // Nutrição
    {
      'id': '16',
      'nome': 'Dra. Gabriela Costa',
      'especialidade': 'Nutricionista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/26.jpg',
      'avaliacao': 4.8,
      'bio':
          'Nutricionista clínica e esportiva. Especialista em emagrecimento, ganho de massa muscular e nutrição comportamental.',
      'formacao': 'CRN 12345/SP - USP',
      'experiencia': '8 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00', '15:00', '16:00'],
      'precoConsulta': 280.0,
      'telefone': '(11) 3456-7805',
      'endereco': 'Rua Haddock Lobo, 800 - Cerqueira César, São Paulo - SP',
    },
    // Fisioterapia
    {
      'id': '17',
      'nome': 'Dr. Felipe Andrade',
      'especialidade': 'Fisioterapeuta',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/75.jpg',
      'avaliacao': 4.7,
      'bio':
          'Fisioterapeuta ortopédico e esportivo. Especialista em reabilitação pós-cirúrgica e lesões musculoesqueléticas.',
      'formacao': 'CREFITO 123456/SP - UNICAMP',
      'experiencia': '11 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '13:00', '14:00', '15:00'],
      'precoConsulta': 200.0,
      'telefone': '(11) 3456-7806',
      'endereco': 'Av. Rebouças, 2000 - Pinheiros, São Paulo - SP',
    },
    // Oftalmologia
    {
      'id': '18',
      'nome': 'Dr. Thiago Barbosa',
      'especialidade': 'Oftalmologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/83.jpg',
      'avaliacao': 4.9,
      'bio':
          'Oftalmologista especializado em cirurgia refrativa, catarata e glaucoma. Equipamentos de última geração.',
      'formacao': 'CRM 78901/SP - UNIFESP',
      'experiencia': '16 anos',
      'horariosDisponiveis': ['08:00', '09:00', '10:00', '14:00', '15:00'],
      'precoConsulta': 420.0,
      'telefone': '(11) 3456-7807',
      'endereco': 'Av. Faria Lima, 2500 - Itaim Bibi, São Paulo - SP',
    },
    // Otorrinolaringologia
    {
      'id': '19',
      'nome': 'Dra. Renata Oliveira',
      'especialidade': 'Otorrinolaringologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/women/33.jpg',
      'avaliacao': 4.8,
      'bio':
          'Otorrinolaringologista especializada em rinoplastia, sinusite crônica e distúrbios do sono. Cirurgia minimamente invasiva.',
      'formacao': 'CRM 89012/SP - USP',
      'experiencia': '13 anos',
      'horariosDisponiveis': ['09:00', '10:00', '11:00', '15:00', '16:00'],
      'precoConsulta': 400.0,
      'telefone': '(11) 3456-7808',
      'endereco': 'Rua Pamplona, 1500 - Jardim Paulista, São Paulo - SP',
    },
    // Urologia
    {
      'id': '20',
      'nome': 'Dr. Alexandre Pereira',
      'especialidade': 'Urologista',
      'imagemUrl': 'https://randomuser.me/api/portraits/men/88.jpg',
      'avaliacao': 4.7,
      'bio':
          'Urologista especializado em saúde do homem, cálculos renais e cirurgia robótica. Prevenção e tratamento do câncer de próstata.',
      'formacao': 'CRM 90123/SP - UNIFESP',
      'experiencia': '19 anos',
      'horariosDisponiveis': ['08:00', '09:00', '13:00', '14:00', '15:00'],
      'precoConsulta': 430.0,
      'telefone': '(11) 3456-7809',
      'endereco': 'Av. Paulista, 2500 - Bela Vista, São Paulo - SP',
    },
  ];

  /// Lista de agendamentos mockados com diversas especialidades.
  static final List<Map<String, dynamic>> agendamentos = [
    // Agendamentos futuros
    {
      'id': '1',
      'medicoId': '1', // Cardiologista
      'pacienteId': 'user123',
      'data': DateTime(2026, 3, 15),
      'horario': '10:00',
      'status': 'agendado',
      'observacoes': 'Consulta de rotina - trazer exames anteriores',
      'tipo': 'Consulta',
      'valor': 450.0,
      'formaPagamento': 'Cartão de crédito',
    },
    {
      'id': '2',
      'medicoId': '7', // Pediatra
      'pacienteId': 'user123',
      'data': DateTime(2026, 3, 18),
      'horario': '09:00',
      'status': 'agendado',
      'observacoes': 'Consulta de puericultura - 6 meses',
      'tipo': 'Puericultura',
      'valor': 320.0,
      'formaPagamento': 'Dinheiro',
    },
    {
      'id': '3',
      'medicoId': '13', // Psicóloga
      'pacienteId': 'user123',
      'data': DateTime(2026, 3, 20),
      'horario': '15:00',
      'status': 'agendado',
      'observacoes': 'Sessão de terapia semanal',
      'tipo': 'Terapia',
      'valor': 220.0,
      'formaPagamento': 'PIX',
    },
    {
      'id': '4',
      'medicoId': '5', // Dermatologista
      'pacienteId': 'user123',
      'data': DateTime(2026, 3, 25),
      'horario': '11:00',
      'status': 'agendado',
      'observacoes': 'Avaliação de manchas na pele',
      'tipo': 'Consulta',
      'valor': 380.0,
      'formaPagamento': 'Cartão de débito',
    },
    {
      'id': '5',
      'medicoId': '15', // Endocrinologista
      'pacienteId': 'user123',
      'data': DateTime(2026, 3, 28),
      'horario': '14:00',
      'status': 'agendado',
      'observacoes': 'Retorno - ajuste de medicação para diabetes',
      'tipo': 'Retorno',
      'valor': 390.0,
      'formaPagamento': 'Convênio',
    },
    // Agendamentos concluídos
    {
      'id': '6',
      'medicoId': '3', // Ortopedista
      'pacienteId': 'user123',
      'data': DateTime(2026, 2, 10),
      'horario': '08:00',
      'status': 'concluido',
      'observacoes': 'Avaliação de dor no joelho - solicitado ressonância',
      'tipo': 'Consulta',
      'valor': 480.0,
      'formaPagamento': 'Cartão de crédito',
      'prescricao': 'Fisioterapia 3x por semana, anti-inflamatório por 7 dias',
      'proximaConsulta': DateTime(2026, 4, 10),
    },
    {
      'id': '7',
      'medicoId': '9', // Ginecologista
      'pacienteId': 'user123',
      'data': DateTime(2026, 2, 15),
      'horario': '10:00',
      'status': 'concluido',
      'observacoes': 'Consulta de rotina - preventivo',
      'tipo': 'Preventivo',
      'valor': 400.0,
      'formaPagamento': 'PIX',
      'prescricao': 'Exames laboratoriais solicitados',
      'proximaConsulta': DateTime(2027, 2, 15),
    },
    {
      'id': '8',
      'medicoId': '11', // Psiquiatra
      'pacienteId': 'user123',
      'data': DateTime(2026, 2, 20),
      'horario': '13:00',
      'status': 'concluido',
      'observacoes': 'Primeira consulta - avaliação inicial',
      'tipo': 'Primeira consulta',
      'valor': 350.0,
      'formaPagamento': 'Cartão de débito',
      'prescricao': 'Iniciado tratamento medicamentoso - retorno em 30 dias',
      'proximaConsulta': DateTime(2026, 3, 22),
    },
    {
      'id': '9',
      'medicoId': '16', // Nutricionista
      'pacienteId': 'user123',
      'data': DateTime(2026, 2, 25),
      'horario': '15:00',
      'status': 'concluido',
      'observacoes': 'Consulta nutricional - plano alimentar',
      'tipo': 'Consulta',
      'valor': 280.0,
      'formaPagamento': 'Dinheiro',
      'prescricao': 'Plano alimentar personalizado entregue',
      'proximaConsulta': DateTime(2026, 3, 25),
    },
    {
      'id': '10',
      'medicoId': '18', // Oftalmologista
      'pacienteId': 'user123',
      'data': DateTime(2026, 1, 30),
      'horario': '09:00',
      'status': 'concluido',
      'observacoes': 'Exame de vista - atualização de grau',
      'tipo': 'Exame',
      'valor': 420.0,
      'formaPagamento': 'Convênio',
      'prescricao': 'Nova receita de óculos emitida',
      'proximaConsulta': DateTime(2027, 1, 30),
    },
    // Agendamentos cancelados
    {
      'id': '11',
      'medicoId': '17', // Fisioterapeuta
      'pacienteId': 'user123',
      'data': DateTime(2026, 2, 5),
      'horario': '14:00',
      'status': 'cancelado',
      'observacoes': 'Cancelado pelo paciente - conflito de horário',
      'tipo': 'Sessão de fisioterapia',
      'valor': 200.0,
      'motivoCancelamento': 'Conflito de agenda',
      'canceladoPor': 'Paciente',
      'dataCancelamento': DateTime(2026, 2, 3),
    },
    {
      'id': '12',
      'medicoId': '6', // Dermatologista
      'pacienteId': 'user123',
      'data': DateTime(2026, 1, 15),
      'horario': '10:00',
      'status': 'cancelado',
      'observacoes': 'Cancelado pela clínica - médico em emergência',
      'tipo': 'Procedimento estético',
      'valor': 420.0,
      'motivoCancelamento': 'Emergência médica',
      'canceladoPor': 'Clínica',
      'dataCancelamento': DateTime(2026, 1, 15),
    },
    {
      'id': '13',
      'medicoId': '14', // Psicólogo
      'pacienteId': 'user123',
      'data': DateTime(2026, 1, 10),
      'horario': '16:00',
      'status': 'cancelado',
      'observacoes': 'Cancelado pelo paciente - viagem',
      'tipo': 'Terapia',
      'valor': 250.0,
      'motivoCancelamento': 'Viagem',
      'canceladoPor': 'Paciente',
      'dataCancelamento': DateTime(2026, 1, 8),
    },
  ];

  /// Perfil do usuário mockado com dados completos.
  static final Map<String, dynamic> usuario = {
    'id': 'user123',
    'nomeCompleto': 'João da Silva Santos',
    'email': 'joao.silva@email.com',
    'cpf': '123.456.789-00',
    'dataNascimento': DateTime(1990, 5, 15),
    'telefone': '(11) 98765-4321',
    'genero': 'Masculino',
    'fotoPerfil': null,
    'endereco': {
      'cep': '01234-567',
      'rua': 'Rua das Flores',
      'bairro': 'Centro',
      'numero': '123',
      'complemento': 'Apto 45',
      'uf': 'SP',
      'cidade': 'São Paulo',
    },
    'documentos': {
      'documentoFrente': null,
      'documentoVerso': null,
      'tipoDocumento': 'RG',
      'numeroDocumento': '12.345.678-9',
    },
    'dadosMedicos': {
      'tipoSanguineo': 'O+',
      'alergias': ['Dipirona', 'Penicilina'],
      'condicoesCronicas': ['Hipertensão'],
      'medicamentosUso': [
        {
          'nome': 'Losartana',
          'dosagem': '50mg',
          'frequencia': '1x ao dia',
          'horario': '08:00',
        },
      ],
      'cirurgiasAnteriores': [
        {
          'tipo': 'Apendicectomia',
          'data': DateTime(2015, 3, 10),
          'hospital': 'Hospital São Paulo',
        },
      ],
      'vacinacao': {
        'covid19': true,
        'gripe': true,
        'tetano': true,
        'ultimaAtualizacao': DateTime(2025, 12, 1),
      },
    },
    'anamnese': {
      'pergunta1': {
        'texto': 'Quais sintomas você está sentindo?',
        'resposta': ['Ansiedade', 'Estresse', 'Insônia'],
      },
      'pergunta2': {
        'texto': 'Você fuma?',
        'resposta': 'Não',
      },
      'pergunta3': {
        'texto': 'Você consome bebidas alcoólicas?',
        'resposta': 'Socialmente',
      },
      'pergunta4': {
        'texto': 'Possui histórico familiar de doenças?',
        'resposta': ['Hipertensão', 'Diabetes'],
      },
      'pergunta5': {
        'texto': 'Pratica atividades físicas regularmente?',
        'resposta': 'Sim, 3x por semana',
      },
      'pergunta6': {
        'texto': 'Qual o motivo principal da consulta?',
        'resposta': 'Melhorar qualidade de vida e controlar ansiedade',
      },
    },
    'preferencias': {
      'notificacoes': true,
      'lembreteConsulta': true,
      'antecedenciaLembrete': 24, // horas
      'emailMarketing': false,
      'compartilharDados': false,
    },
    'convenio': {
      'possuiConvenio': true,
      'nomeConvenio': 'Unimed',
      'numeroCarteirinha': '1234567890123456',
      'validadeCarteirinha': DateTime(2026, 12, 31),
      'plano': 'Enfermaria',
    },
    'contatoEmergencia': {
      'nome': 'Maria da Silva Santos',
      'parentesco': 'Esposa',
      'telefone': '(11) 98765-1234',
    },
    'estatisticas': {
      'totalConsultas': 15,
      'consultasRealizadas': 10,
      'consultasAgendadas': 5,
      'consultasCanceladas': 3,
      'medicosFavoritos': ['1', '13', '15'], // IDs dos médicos
      'especialidadesMaisConsultadas': ['Cardiologista', 'Psicóloga', 'Endocrinologista'],
    },
  };

  /// Lista de banners promocionais mockados.
  /// 
  /// TODO: Substituir imagens de onboarding por imagens reais de banners
  static final List<Map<String, dynamic>> banners = [
    {
      'id': '1',
      'imagemUrl': 'lib/assets/images/onboarding/onb-1.png',
      'titulo': 'Bem-vindo ao Abely',
      'subtitulo': 'Sua saúde em suas mãos. Agende consultas de forma rápida e prática.',
      'link': null,
      'tipo': 'promocao',
      'dataInicio': DateTime(2026, 3, 1),
      'dataFim': DateTime(2026, 3, 31),
      'ativo': true,
    },
    {
      'id': '2',
      'imagemUrl': 'lib/assets/images/onboarding/onb-2.png',
      'titulo': 'Encontre Profissionais',
      'subtitulo': 'Acesse uma rede de médicos qualificados e especializados.',
      'link': null,
      'tipo': 'servico',
      'dataInicio': DateTime(2026, 3, 1),
      'dataFim': DateTime(2026, 6, 30),
      'ativo': true,
    },
    {
      'id': '3',
      'imagemUrl': 'lib/assets/images/onboarding/onb-3.png',
      'titulo': 'Acompanhe seu Histórico',
      'subtitulo': 'Mantenha todas suas consultas e informações organizadas.',
      'link': null,
      'tipo': 'informativo',
      'dataInicio': DateTime(2026, 3, 1),
      'dataFim': DateTime(2026, 4, 30),
      'ativo': true,
    },
  ];

  /// Lista de especialidades médicas mockadas.
  static final List<Map<String, dynamic>> especialidades = [
    {'id': '1', 'nome': 'Cardiologista', 'icone': 'heart'},
    {'id': '2', 'nome': 'Ortopedista', 'icone': 'bone'},
    {'id': '3', 'nome': 'Dermatologista', 'icone': 'hand-sparkles'},
    {'id': '4', 'nome': 'Pediatra', 'icone': 'baby'},
    {'id': '5', 'nome': 'Ginecologista', 'icone': 'venus'},
    {'id': '6', 'nome': 'Psiquiatra', 'icone': 'brain'},
    {'id': '7', 'nome': 'Psicóloga', 'icone': 'comments'},
    {'id': '8', 'nome': 'Psicólogo', 'icone': 'comments'},
    {'id': '9', 'nome': 'Endocrinologista', 'icone': 'dna'},
    {'id': '10', 'nome': 'Nutricionista', 'icone': 'apple-alt'},
    {'id': '11', 'nome': 'Fisioterapeuta', 'icone': 'running'},
    {'id': '12', 'nome': 'Oftalmologista', 'icone': 'eye'},
    {'id': '13', 'nome': 'Otorrinolaringologista', 'icone': 'ear-listen'},
    {'id': '14', 'nome': 'Urologista', 'icone': 'mars'},
  ];

  /// Lista de notificações mockadas.
  static final List<Map<String, dynamic>> notificacoes = [
    {
      'id': '1',
      'titulo': 'Consulta confirmada',
      'mensagem': 'Sua consulta com Dr. Ricardo Mendes foi confirmada para 15/03/2026 às 10:00',
      'tipo': 'agendamento',
      'data': DateTime(2026, 3, 10, 14, 30),
      'lida': false,
      'agendamentoId': '1',
    },
    {
      'id': '2',
      'titulo': 'Lembrete de consulta',
      'mensagem': 'Você tem uma consulta amanhã com Dra. Carolina Ferreira às 09:00',
      'tipo': 'lembrete',
      'data': DateTime(2026, 3, 17, 9, 0),
      'lida': false,
      'agendamentoId': '2',
    },
    {
      'id': '3',
      'titulo': 'Resultado de exame disponível',
      'mensagem': 'O resultado do seu exame de sangue já está disponível',
      'tipo': 'exame',
      'data': DateTime(2026, 3, 8, 11, 15),
      'lida': true,
      'agendamentoId': null,
    },
    {
      'id': '4',
      'titulo': 'Novo médico disponível',
      'mensagem': 'Dr. Alexandre Pereira, urologista, agora está disponível para consultas',
      'tipo': 'informativo',
      'data': DateTime(2026, 3, 5, 10, 0),
      'lida': true,
      'agendamentoId': null,
    },
    {
      'id': '5',
      'titulo': 'Promoção especial',
      'mensagem': 'Ganhe 20% de desconto na sua primeira consulta com novos especialistas',
      'tipo': 'promocao',
      'data': DateTime(2026, 3, 1, 8, 0),
      'lida': true,
      'agendamentoId': null,
    },
    {
      'id': '6',
      'titulo': 'Consulta reagendada',
      'mensagem': 'Sua consulta com Dr. Paulo Henrique Costa foi reagendada para 20/03/2026 às 14:00',
      'tipo': 'agendamento',
      'data': DateTime(2026, 2, 28, 16, 45),
      'lida': true,
      'agendamentoId': null,
    },
    {
      'id': '7',
      'titulo': 'Avalie sua consulta',
      'mensagem': 'Como foi sua experiência com Dra. Beatriz Lima? Deixe sua avaliação',
      'tipo': 'avaliacao',
      'data': DateTime(2026, 2, 16, 12, 0),
      'lida': true,
      'agendamentoId': '7',
    },
  ];

  /// Lista de pagamentos mockados com diferentes status e formas de pagamento.
  ///
  /// TODO: Adicionar status de reembolso antes de integrar gateway de pagamento
  static final List<Map<String, dynamic>> pagamentos = [
    // Pagamentos realizados (pago)
    {
      'id': 'pag1',
      'agendamentoId': '6',
      'pacienteId': 'user123',
      'medicoId': '3',
      'valor': 480.0,
      'status': 'pago',
      'formaPagamento': 'Cartão de crédito',
      'dataPagamento': DateTime(2026, 2, 10, 8, 0),
      'numeroTransacao': 'TRX20260210080001',
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 480.0,
    },
    {
      'id': 'pag2',
      'agendamentoId': '7',
      'pacienteId': 'user123',
      'medicoId': '9',
      'valor': 400.0,
      'status': 'pago',
      'formaPagamento': 'Pix',
      'dataPagamento': DateTime(2026, 2, 15, 10, 0),
      'numeroTransacao': 'PIX20260215100001',
      'taxas': 0.0,
      'descontos': 40.0,
      'valorTotal': 360.0,
    },
    {
      'id': 'pag3',
      'agendamentoId': '8',
      'pacienteId': 'user123',
      'medicoId': '11',
      'valor': 350.0,
      'status': 'pago',
      'formaPagamento': 'Cartão de débito',
      'dataPagamento': DateTime(2026, 2, 20, 13, 0),
      'numeroTransacao': 'TRX20260220130001',
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 350.0,
    },
    {
      'id': 'pag4',
      'agendamentoId': '9',
      'pacienteId': 'user123',
      'medicoId': '16',
      'valor': 280.0,
      'status': 'pago',
      'formaPagamento': 'Pagar na clínica',
      'dataPagamento': DateTime(2026, 2, 25, 15, 0),
      'numeroTransacao': 'CLI20260225150001',
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 280.0,
    },
    {
      'id': 'pag5',
      'agendamentoId': '10',
      'pacienteId': 'user123',
      'medicoId': '18',
      'valor': 420.0,
      'status': 'pago',
      'formaPagamento': 'Boleto',
      'dataPagamento': DateTime(2026, 1, 30, 9, 0),
      'numeroTransacao': 'BOL20260130090001',
      'taxas': 2.5,
      'descontos': 0.0,
      'valorTotal': 422.5,
    },
    // Pagamentos pendentes
    {
      'id': 'pag6',
      'agendamentoId': '1',
      'pacienteId': 'user123',
      'medicoId': '1',
      'valor': 450.0,
      'status': 'pendente',
      'formaPagamento': 'Cartão de crédito',
      'dataPagamento': null,
      'numeroTransacao': null,
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 450.0,
    },
    {
      'id': 'pag7',
      'agendamentoId': '2',
      'pacienteId': 'user123',
      'medicoId': '7',
      'valor': 320.0,
      'status': 'pendente',
      'formaPagamento': 'Pix',
      'dataPagamento': null,
      'numeroTransacao': null,
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 320.0,
    },
    {
      'id': 'pag8',
      'agendamentoId': '3',
      'pacienteId': 'user123',
      'medicoId': '13',
      'valor': 220.0,
      'status': 'pendente',
      'formaPagamento': 'Cartão de débito',
      'dataPagamento': null,
      'numeroTransacao': null,
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 220.0,
    },
    // Pagamentos cancelados
    {
      'id': 'pag9',
      'agendamentoId': '11',
      'pacienteId': 'user123',
      'medicoId': '17',
      'valor': 200.0,
      'status': 'cancelado',
      'formaPagamento': 'Pix',
      'dataPagamento': null,
      'numeroTransacao': null,
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 200.0,
    },
    {
      'id': 'pag10',
      'agendamentoId': '12',
      'pacienteId': 'user123',
      'medicoId': '6',
      'valor': 420.0,
      'status': 'cancelado',
      'formaPagamento': 'Cartão de crédito',
      'dataPagamento': null,
      'numeroTransacao': null,
      'taxas': 0.0,
      'descontos': 0.0,
      'valorTotal': 420.0,
    },
  ];

  /// Lista de receitas médicas mockadas com diferentes status.
  static final List<Map<String, dynamic>> receitas = [
    // Receitas ativas (dentro da validade de 30 dias)
    {
      'id': 'rec1',
      'agendamentoId': '6',
      'medicoId': '3',
      'medicoNome': 'Dr. Paulo Henrique Costa',
      'medicoCRM': 'CRM 67890/SP',
      'pacienteId': 'user123',
      'dataEmissao': DateTime(2026, 2, 10),
      'validade': DateTime(2026, 3, 12), // 30 dias após emissão
      'status': 'ativa',
      'medicamentos': [
        {
          'nome': 'Ibuprofeno',
          'dosagem': '600mg',
          'frequencia': '8 em 8 horas',
          'duracao': '7 dias',
        },
        {
          'nome': 'Omeprazol',
          'dosagem': '20mg',
          'frequencia': '1x ao dia (em jejum)',
          'duracao': '14 dias',
        },
      ],
      'observacoes': 'Tomar com alimentos. Evitar atividades físicas intensas durante o tratamento.',
    },
    {
      'id': 'rec2',
      'agendamentoId': '8',
      'medicoId': '11',
      'medicoNome': 'Dr. Carlos Eduardo Santos',
      'medicoCRM': 'CRM 45678/SP',
      'pacienteId': 'user123',
      'dataEmissao': DateTime(2026, 2, 20),
      'validade': DateTime(2026, 3, 22), // 30 dias após emissão
      'status': 'ativa',
      'medicamentos': [
        {
          'nome': 'Sertralina',
          'dosagem': '50mg',
          'frequencia': '1x ao dia (pela manhã)',
          'duracao': '30 dias',
        },
        {
          'nome': 'Clonazepam',
          'dosagem': '0,5mg',
          'frequencia': '1x ao dia (à noite)',
          'duracao': '30 dias',
        },
      ],
      'observacoes': 'Não interromper o tratamento sem orientação médica. Evitar consumo de álcool.',
    },
    {
      'id': 'rec3',
      'agendamentoId': '9',
      'medicoId': '16',
      'medicoNome': 'Dra. Gabriela Costa',
      'medicoCRM': 'CRN 12345/SP',
      'pacienteId': 'user123',
      'dataEmissao': DateTime(2026, 2, 25),
      'validade': DateTime(2026, 3, 27), // 30 dias após emissão
      'status': 'ativa',
      'medicamentos': [
        {
          'nome': 'Polivitamínico',
          'dosagem': '1 cápsula',
          'frequencia': '1x ao dia (após café da manhã)',
          'duracao': '90 dias',
        },
        {
          'nome': 'Ômega 3',
          'dosagem': '1000mg',
          'frequencia': '1x ao dia (após almoço)',
          'duracao': '90 dias',
        },
        {
          'nome': 'Vitamina D',
          'dosagem': '2000 UI',
          'frequencia': '1x ao dia',
          'duracao': '90 dias',
        },
      ],
      'observacoes': 'Suplementação nutricional conforme plano alimentar. Tomar com refeições.',
    },
    {
      'id': 'rec4',
      'agendamentoId': '7',
      'medicoId': '9',
      'medicoNome': 'Dra. Beatriz Lima',
      'medicoCRM': 'CRM 23456/SP',
      'pacienteId': 'user123',
      'dataEmissao': DateTime(2026, 2, 15),
      'validade': DateTime(2026, 3, 17), // 30 dias após emissão
      'status': 'ativa',
      'medicamentos': [
        {
          'nome': 'Ácido Fólico',
          'dosagem': '5mg',
          'frequencia': '1x ao dia',
          'duracao': '30 dias',
        },
      ],
      'observacoes': 'Suplementação preventiva. Retornar em 30 dias para reavaliação.',
    },
    // Receitas vencidas (mais de 30 dias após emissão)
    {
      'id': 'rec5',
      'agendamentoId': '10',
      'medicoId': '18',
      'medicoNome': 'Dr. Thiago Barbosa',
      'medicoCRM': 'CRM 78901/SP',
      'pacienteId': 'user123',
      'dataEmissao': DateTime(2026, 1, 5),
      'validade': DateTime(2026, 2, 4), // 30 dias após emissão
      'status': 'vencida',
      'medicamentos': [
        {
          'nome': 'Colírio Lubrificante',
          'dosagem': '1 gota',
          'frequencia': '4x ao dia',
          'duracao': '30 dias',
        },
      ],
      'observacoes': 'Aplicar nos dois olhos. Não usar lentes de contato durante o tratamento.',
    },
    {
      'id': 'rec6',
      'agendamentoId': null,
      'medicoId': '1',
      'medicoNome': 'Dr. Ricardo Mendes',
      'medicoCRM': 'CRM 45678/SP',
      'pacienteId': 'user123',
      'dataEmissao': DateTime(2025, 12, 10),
      'validade': DateTime(2026, 1, 9), // 30 dias após emissão
      'status': 'vencida',
      'medicamentos': [
        {
          'nome': 'Losartana',
          'dosagem': '50mg',
          'frequencia': '1x ao dia (pela manhã)',
          'duracao': '90 dias',
        },
        {
          'nome': 'Hidroclorotiazida',
          'dosagem': '25mg',
          'frequencia': '1x ao dia (pela manhã)',
          'duracao': '90 dias',
        },
        {
          'nome': 'Sinvastatina',
          'dosagem': '20mg',
          'frequencia': '1x ao dia (à noite)',
          'duracao': '90 dias',
        },
      ],
      'observacoes': 'Medicação de uso contínuo para controle de hipertensão e colesterol. Manter dieta com baixo teor de sódio.',
    },
  ];

  /// Informações completas da clínica.
  static final Map<String, dynamic> clinicaInfo = {
    'nome': 'Clínica Abely',
    'endereco': {
      'rua': 'Av. Paulista',
      'numero': '1000',
      'complemento': 'Conjunto 501',
      'bairro': 'Bela Vista',
      'cidade': 'São Paulo',
      'uf': 'SP',
      'cep': '01310-100',
    },
    'telefone': '(11) 3456-7890',
    'whatsapp': '(11) 98765-4321',
    'horarioFuncionamento': {
      'segunda': '08:00 - 18:00',
      'terca': '08:00 - 18:00',
      'quarta': '08:00 - 18:00',
      'quinta': '08:00 - 18:00',
      'sexta': '08:00 - 18:00',
      'sabado': '08:00 - 12:00',
      'domingo': 'Fechado',
    },
    'contatos': [
      {
        'tipo': 'Recepção',
        'telefone': '(11) 3456-7890',
        'horario': 'Seg-Sex: 08:00-18:00 | Sáb: 08:00-12:00',
        'icone': 'phone',
      },
      {
        'tipo': 'Plantão 24h',
        'telefone': '(11) 3456-7899',
        'horario': '24 horas',
        'icone': 'phone',
      },
      {
        'tipo': 'WhatsApp',
        'telefone': '(11) 98765-4321',
        'horario': 'Seg-Sex: 08:00-18:00',
        'icone': 'whatsapp',
      },
    ],
    'coordenadas': {
      'latitude': -23.561684,
      'longitude': -46.655981,
    },
  };

  /// Datas disponíveis para agendamento (próximos 30 dias).
  static List<DateTime> get datasDisponiveis {
    final hoje = DateTime.now();
    return List.generate(
      30,
      (index) => hoje.add(Duration(days: index + 1)),
    );
  }

  /// Horários disponíveis para agendamento.
  static const List<String> horariosDisponiveis = [
    '08:00',
    '09:00',
    '10:00',
    '11:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
    '17:00',
  ];

  // Métodos auxiliares para consulta de dados

  /// Retorna médico por ID.
  static Map<String, dynamic>? getMedicoById(String id) {
    try {
      return medicos.firstWhere((medico) => medico['id'] == id);
    } catch (e) {
      return null;
    }
  }

  /// Retorna médicos filtrados por especialidade.
  static List<Map<String, dynamic>> getMedicosByEspecialidade(
      String especialidade) {
    if (especialidade == 'Todos') return medicos;
    return medicos
        .where((medico) => medico['especialidade'] == especialidade)
        .toList();
  }

  /// Retorna agendamentos filtrados por status.
  static List<Map<String, dynamic>> getAgendamentosByStatus(String status) {
    return agendamentos
        .where((agendamento) => agendamento['status'] == status)
        .toList();
  }

  /// Retorna próximo agendamento do usuário.
  static Map<String, dynamic>? getProximoAgendamento() {
    final agendados = getAgendamentosByStatus('agendado');
    if (agendados.isEmpty) return null;

    agendados.sort((a, b) => a['data'].compareTo(b['data']));
    return agendados.first;
  }

  /// Retorna horários disponíveis para uma data específica.
  static List<String> getHorariosDisponiveisPorData(DateTime data) {
    return horariosDisponiveis;
  }

  /// Retorna médicos favoritos do usuário.
  static List<Map<String, dynamic>> getMedicosFavoritos() {
    final favoritos = usuario['estatisticas']['medicosFavoritos'] as List;
    return medicos
        .where((medico) => favoritos.contains(medico['id']))
        .toList();
  }

  /// Retorna histórico completo de agendamentos do usuário.
  static List<Map<String, dynamic>> getHistoricoCompleto() {
    final historico = List<Map<String, dynamic>>.from(agendamentos);
    historico.sort((a, b) => b['data'].compareTo(a['data']));
    return historico;
  }

  /// Retorna agendamentos por período.
  static List<Map<String, dynamic>> getAgendamentosPorPeriodo(
      DateTime inicio, DateTime fim) {
    return agendamentos
        .where((agendamento) =>
            agendamento['data'].isAfter(inicio.subtract(Duration(days: 1))) &&
            agendamento['data'].isBefore(fim.add(Duration(days: 1))))
        .toList();
  }

  /// Retorna médicos por nome (busca).
  static List<Map<String, dynamic>> buscarMedicosPorNome(String query) {
    if (query.isEmpty) return medicos;
    final queryLower = query.toLowerCase();
    return medicos
        .where((medico) =>
            medico['nome'].toString().toLowerCase().contains(queryLower) ||
            medico['especialidade']
                .toString()
                .toLowerCase()
                .contains(queryLower))
        .toList();
  }

  /// Retorna estatísticas do usuário.
  static Map<String, dynamic> getEstatisticasUsuario() {
    return usuario['estatisticas'] as Map<String, dynamic>;
  }

  /// Retorna dados médicos do usuário.
  static Map<String, dynamic> getDadosMedicos() {
    return usuario['dadosMedicos'] as Map<String, dynamic>;
  }

  /// Retorna convênio do usuário.
  static Map<String, dynamic>? getConvenioUsuario() {
    final convenio = usuario['convenio'] as Map<String, dynamic>?;
    if (convenio?['possuiConvenio'] == true) {
      return convenio;
    }
    return null;
  }

  /// Retorna agendamento por ID.
  static Map<String, dynamic>? getAgendamentoById(String id) {
    try {
      return agendamentos.firstWhere((agendamento) => agendamento['id'] == id);
    } catch (e) {
      return null;
    }
  }

  /// Retorna médico do próximo agendamento com dados completos.
  static Map<String, dynamic>? getMedicoProximoAgendamento() {
    final proximo = getProximoAgendamento();
    if (proximo == null) return null;
    return getMedicoById(proximo['medicoId']);
  }

  /// Retorna lista de especialidades únicas dos médicos.
  static List<String> getEspecialidadesDisponiveis() {
    final especialidadesSet = <String>{};
    for (var medico in medicos) {
      especialidadesSet.add(medico['especialidade']);
    }
    return especialidadesSet.toList()..sort();
  }

  /// Retorna médicos com melhor avaliação (acima de 4.8).
  static List<Map<String, dynamic>> getMedicosRecomendados() {
    return medicos.where((medico) => medico['avaliacao'] >= 4.8).toList();
  }

  /// Simula toggle de favorito (retorna novo estado).
  static bool toggleFavorito(String medicoId) {
    final favoritos =
        usuario['estatisticas']['medicosFavoritos'] as List<dynamic>;
    if (favoritos.contains(medicoId)) {
      favoritos.remove(medicoId);
      return false;
    } else {
      favoritos.add(medicoId);
      return true;
    }
  }

  /// Verifica se médico está nos favoritos.
  static bool isMedicoFavorito(String medicoId) {
    final favoritos = usuario['estatisticas']['medicosFavoritos'] as List;
    return favoritos.contains(medicoId);
  }

  /// Retorna todas as notificações ordenadas por data (mais recentes primeiro).
  static List<Map<String, dynamic>> getNotificacoes() {
    final lista = List<Map<String, dynamic>>.from(notificacoes);
    lista.sort((a, b) => b['data'].compareTo(a['data']));
    return lista;
  }

  /// Retorna apenas notificações não lidas.
  static List<Map<String, dynamic>> getNotificacoesNaoLidas() {
    return notificacoes.where((n) => n['lida'] == false).toList();
  }

  /// Retorna contagem de notificações não lidas.
  static int getContagemNotificacoesNaoLidas() {
    return notificacoes.where((n) => n['lida'] == false).length;
  }

  /// Marca notificação como lida.
  static void marcarNotificacaoComoLida(String id) {
    final notificacao = notificacoes.firstWhere((n) => n['id'] == id);
    notificacao['lida'] = true;
  }

  /// Marca todas as notificações como lidas.
  static void marcarTodasNotificacoesComoLidas() {
    for (var notificacao in notificacoes) {
      notificacao['lida'] = true;
    }
  }

  /// Retorna notificação por ID.
  static Map<String, dynamic>? getNotificacaoById(String id) {
    try {
      return notificacoes.firstWhere((n) => n['id'] == id);
    } catch (e) {
      return null;
    }
  }

  /// Retorna pagamentos filtrados por status.
  static List<Map<String, dynamic>> getPagamentosByStatus(String status) {
    if (status == 'Todos') return pagamentos;
    return pagamentos
        .where((pagamento) => pagamento['status'] == status.toLowerCase())
        .toList();
  }

  /// Retorna pagamento por ID.
  static Map<String, dynamic>? getPagamentoById(String id) {
    try {
      return pagamentos.firstWhere((pagamento) => pagamento['id'] == id);
    } catch (e) {
      return null;
    }
  }

  /// Retorna pagamentos do paciente ordenados por data (mais recentes primeiro).
  static List<Map<String, dynamic>> getPagamentosByPaciente(String pacienteId) {
    final lista = pagamentos
        .where((pagamento) => pagamento['pacienteId'] == pacienteId)
        .toList();
    lista.sort((a, b) {
      final dataA = a['dataPagamento'] as DateTime?;
      final dataB = b['dataPagamento'] as DateTime?;
      if (dataA == null && dataB == null) return 0;
      if (dataA == null) return 1;
      if (dataB == null) return -1;
      return dataB.compareTo(dataA);
    });
    return lista;
  }

  /// Retorna receitas filtradas por status.
  static List<Map<String, dynamic>> getReceitasByStatus(String status) {
    if (status == 'Todas') return receitas;
    return receitas
        .where((receita) => receita['status'] == status.toLowerCase())
        .toList();
  }

  /// Retorna receita por ID.
  static Map<String, dynamic>? getReceitaById(String id) {
    try {
      return receitas.firstWhere((receita) => receita['id'] == id);
    } catch (e) {
      return null;
    }
  }

  /// Retorna receitas ativas (não vencidas).
  static List<Map<String, dynamic>> getReceitasAtivas() {
    return receitas.where((receita) => receita['status'] == 'ativa').toList();
  }

  /// Retorna receitas vencidas.
  static List<Map<String, dynamic>> getReceitasVencidas() {
    return receitas
        .where((receita) => receita['status'] == 'vencida')
        .toList();
  }

  /// Retorna informações completas da clínica.
  static Map<String, dynamic> getClinicaInfo() {
    return clinicaInfo;
  }

  /// Retorna lista de contatos de emergência da clínica.
  static List<Map<String, dynamic>> getContatosEmergencia() {
    return clinicaInfo['contatos'] as List<Map<String, dynamic>>;
  }
}
