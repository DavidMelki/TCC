-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 02/12/2026 às 15:24
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `eicamargo`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `comentarios`
--

CREATE TABLE `comentarios` (
  `id` int(11) NOT NULL,
  `sugestao_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `comentario` text NOT NULL,
  `data_criacao` datetime DEFAULT current_timestamp(),
  `nome` varchar(100) DEFAULT 'Você'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `comentarios`
--

INSERT INTO `comentarios` (`id`, `sugestao_id`, `usuario_id`, `comentario`, `data_criacao`, `nome`) VALUES
(63, 96, 7, 'Não Concordo!', '2026-09-17 08:51:46', 'Alexandre'),
(64, 101, 6, 'SIM!', '2026-09-17 08:53:52', 'Julia'),
(65, 101, 10, 'super concordo rs', '2026-09-17 09:11:28', 'rafaela'),
(66, 97, 17, '😁', '2026-10-29 08:58:45', 'Leonardo Buso');

-- --------------------------------------------------------

--
-- Estrutura para tabela `comunicados`
--

CREATE TABLE `comunicados` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `curso_id` int(11) DEFAULT NULL,
  `titulo` varchar(150) NOT NULL,
  `conteudo` text NOT NULL,
  `data_criacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `comunicados`
--

INSERT INTO `comunicados` (`id`, `usuario_id`, `curso_id`, `titulo`, `conteudo`, `data_criacao`) VALUES
(15, 25, 3, 'Prezados alunos, seguem os principais avisos para o próximo período:', '📌 Para todas as turmas\r\n\r\nA presença é obrigatória, principalmente nas aulas de laboratório.\r\nCuidem dos equipamentos e não consumam alimentos ou bebidas nos laboratórios.\r\nAcompanhem os avisos pelo Eicamargo.\r\nUsem a internet e as ferramentas de IA com ética, sem plágio ou cópia de projetos.\r\n\r\n💻 1º ano: foco em lógica de programação e algoritmos. Pratiquem um pouco todo dia.\r\n\r\n🚀 2º ano: projetos em equipe com entrega parcial em 02/11 e final em 10/11. Usem o GitHub para montar seu portfólio.\r\n\r\n🎓 3º ano: apresentação final do TCC em 03/12. Fiquem atentos à documentação para a conclusão do curso.\r\n\r\n\r\nDúvidas? Procurem a coordenação às [dia/horário] ou pelo e-mail [e-mail].\r\n\r\nContem comigo! Errar faz parte do aprendizado, e desistir não.\r\n\r\nAtenciosamente,\r\nBruno Cano', '2026-12-01 22:17:35'),
(17, 25, NULL, 'Bem-vindos à plataforma da nossa escola! 🎉', 'Olá, alunos, professores e funcionários!\r\n\r\nSeja bem-vindo(a) à plataforma da nossa comunidade escolar! Este espaço foi pensado para aproximar todos nós, e agora você faz parte dele.\r\n\r\nPara começar, que tal:\r\n\r\nCompletar o seu perfil: adicione uma foto, uma capa e uma biografia para os colegas te conhecerem.\r\nDar uma olhada nos comunicados: é lá que a coordenação e a direção publicam os avisos importantes.\r\nPostar uma sugestão: tem uma ideia para melhorar a escola? Compartilhe, e não esqueça de curtir e comentar as ideias dos colegas.\r\nExplorar as vendas: veja o que os colegas estão oferecendo ou anuncie o seu produto.\r\nMandar uma mensagem: converse com quem você quiser, sem sair da plataforma.\r\n\r\nCombinados da casa: vamos manter o respeito, o bom senso e o foco na nossa comunidade. Conteúdos inadequados podem ser removidos pela coordenação ou pela direção.\r\n\r\nEsta plataforma é um projeto em construção, e a sua opinião faz toda a diferença. Se tiver dúvidas ou ideias para melhorá-la, fale com a coordenação ou use a aba Sugestões.\r\n\r\nQue a gente aproveite bem esse espaço, juntos! 💙\r\n\r\nCoordenação de Análise e Desenvolvimento de Sistemas', '2026-12-02 10:24:13'),
(18, 25, 3, 'Olá, turmas!', 'A plataforma da nossa escola já está no ar, e como somos o curso que mais entende de sistemas, queremos contar com vocês de um jeito especial.\r\n\r\nO que esperamos de vocês:\r\n\r\n1º ano: explorem a plataforma, façam o cadastro com o código do curso e participem das sugestões. Vocês têm um olhar novo e podem apontar o que ainda dá para melhorar.\r\n2º ano: testem as funcionalidades com atenção. Se encontrarem algum erro ou comportamento estranho, avisem a coordenação com o máximo de detalhes possível: o que vocês estavam fazendo e o que aconteceu.\r\n3º ano: vocês são a referência do curso. Ajudem os colegas mais novos, compartilhem o que aprenderam e usem a plataforma como exemplo de projeto real.\r\n\r\nUma oportunidade para o portfólio:\r\nUma plataforma em uso por toda a escola é um ótimo exemplo de projeto de software: usuários reais, banco de dados, controle de acesso e moderação. Quem tiver ideias de novas funcionalidades ou melhorias pode postar na aba Sugestões, e as mais apoiadas podem virar projetos do curso.\r\n\r\nLembrete importante:\r\nPor conhecerem o sistema melhor que os outros cursos, esperamos que vocês deem o exemplo. Usem a plataforma com respeito, não tentem burlar regras de acesso e avisem a coordenação sobre qualquer falha de segurança que encontrarem, em vez de explorá-la. Publicações inadequadas podem ser removidas pela coordenação ou pela direção.\r\n\r\nBom uso, bons estudos e bom código! 💙\r\n\r\nCoordenação de Análise e Desenvolvimento de Sistemas', '2026-12-02 10:30:06'),
(20, 26, 11, 'Semana da Alimentação Saudável: participe!', 'Olá, turmas de Nutrição e Dietética! 🍎\r\n\r\nEstá chegando a Semana da Alimentação Saudável, uma ação do nosso curso aberta a toda a escola. Vocês vão mostrar na prática o que aprendem em sala.\r\n\r\nQuando: 03/12\r\nOnde: Etec Professor Camargo Aranha\r\n\r\nO que vamos fazer:\r\n\r\nMesa de degustação: preparações saudáveis feitas pelas turmas, com ingredientes e informações nutricionais à mostra.\r\nDicas rápidas: cartazes e conversas sobre hidratação, lanches equilibrados e leitura de rótulos.\r\nDesafio do lanche: os colegas de outros cursos podem trazer seus lanches para receber dicas de melhorias simples.\r\n\r\nComo participar:\r\n\r\nEscolham em grupo uma preparação e avisem a coordenação até [inserir prazo].\r\nInformem os ingredientes e os possíveis alérgenos (leite, ovo, glúten, amendoim).\r\nNo dia, venham de uniforme completo, com cabelo preso e unhas curtas.\r\nCuidem da higiene no preparo, na conservação e na entrega dos alimentos.\r\n\r\nOutras formas de ajudar: quem preferir pode contribuir com a divulgação, a montagem dos cartazes, a organização do espaço ou o registro de fotos do evento.\r\n\r\nVamos mostrar como alimentação saudável pode ser saborosa e acessível! 💚\r\n\r\nCoordenação de Nutrição e Dietética', '2026-12-02 10:47:23');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `codigo_coordenador` varchar(20) NOT NULL,
  `codigo_professor` varchar(50) DEFAULT NULL,
  `codigo_aluno` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`id`, `nome`, `codigo_coordenador`, `codigo_professor`, `codigo_aluno`) VALUES
(1, 'Administração', 'ADM-COORD-01', NULL, 'ADM-ALUNO-01'),
(2, 'Gastronomia', 'GAS-COORD-02', NULL, 'GAS-ALUNO-02'),
(3, 'Análise e Desenvolvimento de Sistemas', 'ADS-COORD-03', NULL, 'ADS-ALU-03'),
(4, 'Direção', 'DRC-COORD-04', NULL, 'DRC-ALUNO-04'),
(6, 'Contabilidade', 'CTB-COORD-06', NULL, 'CTB-ALUNO-06'),
(7, 'Eventos', 'EVT-COORD-07', NULL, 'EVT-ALUNO-07'),
(8, 'Finanças', 'FIN-COORD-08', NULL, 'FIN-ALUNO-08'),
(9, 'Guia de Turismo', 'GTR-COORD-09', NULL, 'GTR-ALUNO-09'),
(10, 'Marketing', 'MKT-COORD-10', NULL, 'MKT-ALUNO-10'),
(11, 'Nutrição e Dietética', 'NUT-COORD-11', NULL, 'NUT-ALUNO-11'),
(12, 'Serviços Públicos', 'SPB-COORD-12', NULL, 'SPB-ALUNO-12'),
(13, 'Especialização Técnica em Gastronomia Brasileira', 'GBR-COORD-13', NULL, 'GBR-ALUNO-13');

-- --------------------------------------------------------

--
-- Estrutura para tabela `curtidas`
--

CREATE TABLE `curtidas` (
  `id` int(11) NOT NULL,
  `sugestao_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `data_curtida` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `curtidas`
--

INSERT INTO `curtidas` (`id`, `sugestao_id`, `usuario_id`, `data_curtida`) VALUES
(6, 97, 7, '2026-10-29 11:33:32'),
(7, 97, 16, '2026-10-29 11:34:04'),
(11, 97, 17, '2026-10-29 11:59:05'),
(12, 103, 18, '2026-11-18 01:43:59'),
(14, 103, 23, '2026-12-02 00:32:49'),
(15, 104, 23, '2026-12-02 00:54:14'),
(16, 103, 24, '2026-12-02 00:55:46'),
(17, 105, 23, '2026-12-02 01:06:49'),
(19, 106, 25, '2026-12-02 13:35:15'),
(20, 104, 25, '2026-12-02 13:35:20'),
(21, 104, 26, '2026-12-02 13:47:48'),
(22, 106, 26, '2026-12-02 13:47:49'),
(23, 104, 18, '2026-12-02 13:59:09');

-- --------------------------------------------------------

--
-- Estrutura para tabela `favoritos_vendas`
--

CREATE TABLE `favoritos_vendas` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `favoritos_vendas`
--

INSERT INTO `favoritos_vendas` (`id`, `venda_id`, `usuario_id`, `data_criacao`) VALUES
(1, 17, 7, '2026-10-29 11:41:01'),
(3, 17, 16, '2026-10-29 11:41:27'),
(4, 16, 16, '2026-10-29 11:41:28'),
(7, 17, 17, '2026-10-29 11:58:11'),
(10, 16, 17, '2026-10-29 11:58:13'),
(11, 27, 22, '2026-11-18 01:41:06'),
(12, 27, 18, '2026-11-18 01:48:53'),
(13, 28, 18, '2026-11-18 01:48:56'),
(14, 28, 24, '2026-12-02 01:00:56'),
(16, 35, 24, '2026-12-02 01:01:00'),
(18, 28, 25, '2026-12-02 13:35:29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagens`
--

CREATE TABLE `mensagens` (
  `id` int(11) NOT NULL,
  `remetente_id` int(11) NOT NULL,
  `destinatario_id` int(11) NOT NULL,
  `mensagem` text NOT NULL,
  `anexo` varchar(255) DEFAULT NULL,
  `data_envio` timestamp NOT NULL DEFAULT current_timestamp(),
  `lida` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `mensagens`
--

INSERT INTO `mensagens` (`id`, `remetente_id`, `destinatario_id`, `mensagem`, `anexo`, `data_envio`, `lida`) VALUES
(32, 18, 19, 'oi', NULL, '2026-11-04 00:59:54', 0),
(33, 22, 18, 'Oie', NULL, '2026-11-18 01:31:42', 1),
(34, 18, 22, 'Olá! Gostaria de reservar o item: Brigadeiro Tradicional', NULL, '2026-11-18 01:48:45', 0),
(35, 24, 18, 'Olá! Gostaria de reservar o item: Torta de Limão Individual', NULL, '2026-12-02 00:58:56', 1),
(36, 24, 19, 'Olá, gostaria de conversar com o senhor sobre aquele incidente que ocorreu durante as aulas.', NULL, '2026-12-02 01:02:49', 0),
(38, 18, 24, 'Reservado! Pode vir buscar no horário do intervalo. ❤️', NULL, '2026-12-02 14:04:39', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `sugestoes`
--

CREATE TABLE `sugestoes` (
  `id` int(11) NOT NULL,
  `descricao` text NOT NULL,
  `data_criacao` datetime DEFAULT current_timestamp(),
  `nome` varchar(100) DEFAULT 'Você',
  `usuario` varchar(100) DEFAULT '@usuario',
  `likes` int(11) DEFAULT 0,
  `usuario_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `sugestoes`
--

INSERT INTO `sugestoes` (`id`, `descricao`, `data_criacao`, `nome`, `usuario`, `likes`, `usuario_id`) VALUES
(96, 'Sugiro que...', '2026-08-27 08:00:23', 'Você', '@usuario', 0, 5),
(97, 'Minha sugestão é criar mais espaços de convivência na escola, com bancos, mesas e lugares para os alunos descansarem durante o intervalo. Acho que isso deixaria a escola mais confortável e agradável para todos.', '2026-09-01 21:29:06', 'Você', '@usuario', 3, 6),
(101, 'acho que a entrada na escola devia ser a partir das 9h', '2026-09-17 08:05:28', 'Você', '@usuario', 0, 14),
(103, 'Faltam mais tomadas e mesas nas áreas comuns e no pátio para quem chega mais cedo ou precisa ficar na escola entre um turno e outro para estudar e fazer trabalhos em grupo.', '2026-11-17 22:25:24', 'Você', '@usuario', 3, 18),
(104, 'Poderíamos ter mais visitas técnicas, palestras com profissionais da área e workshops práticos para conectar melhor a teoria das aulas com o que o mercado realmente exige hoje.', '2026-11-17 22:26:58', 'Você', '@usuario', 4, 22),
(105, 'Menos peso nas mochilas! Armários para guardar material e mais uso de livros digitais ajudam a cuidar da coluna dos estudantes 🙃', '2026-12-01 21:53:52', 'Você', '@usuario', 1, 23),
(106, 'Feiras de ciências, mostras culturais e saraus que valorizem o talento dos alunos. Todo mundo tem algo para mostrar! 🧪🥼', '2026-12-01 22:04:06', 'Você', '@usuario', 2, 24);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp(),
  `foto_perfil` varchar(255) DEFAULT 'default.png',
  `biografia` text DEFAULT NULL,
  `ano` tinyint(4) DEFAULT NULL,
  `curso` varchar(100) DEFAULT NULL,
  `funcao` varchar(100) DEFAULT NULL,
  `foto_capa` varchar(255) DEFAULT NULL,
  `tipo` enum('aluno','coordenador','professor','diretor') DEFAULT 'aluno',
  `curso_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `data_criacao`, `foto_perfil`, `biografia`, `ano`, `curso`, `funcao`, `foto_capa`, `tipo`, `curso_id`) VALUES
(18, 'Bruna de Mello', 'bruna@aluno.cps.sp.gov.br', '$2y$10$4cXkQZou2bTJcE3kZQkOa.N1ITBUKE2hTTS.3zgra9OQt/WpCOOPu', '2026-11-04 00:01:43', 'perfil_6aea76cee55501.75373739.jpeg', '', 3, 'Analise e Desenvolvimento de Sistemas', NULL, 'capa_6aea76cee63032.63165704.jpg', 'aluno', 3),
(19, 'Davi Afonso', 'daviafonso@cps.sp.gov.br', '$2y$10$ukJm/lNgc0o44PEXRQmjJOdwQHA5SHIsA0iNtWqkG7t7VeLiBjcNK', '2026-11-04 00:45:20', 'perfil_6afcef1c506c97.04735577.png', '', NULL, NULL, 'Diretor', 'capa_6afcef6c2dddc6.18004469.jpg', 'diretor', 4),
(22, 'David Melquiades', 'melquiades@aluno.cps.sp.gov.br', '$2y$10$jffdZsAHoR9QG1IF8Wdsq.5Ak5yduzt5g.gdvkobk4Im7OGgjk3iO', '2026-11-18 01:26:12', 'perfil_6b1022efdff4f0.65381103.jpg', '', 3, 'Analise e Desenvolvimento de Sistemas', NULL, 'capa_6afcffa3196cd6.33954939.jpg', 'aluno', 3),
(23, 'Sophia', 'sophia@aluno.cps.sp.gov.br', '$2y$10$WUw4bgn3Ot9pe3O9xppqR.cAxcOVVrBuusYxxNtt87CsapwiuJcc.', '2026-12-02 00:32:07', 'perfil_6b0f6ef2df7f04.80767118.jpg', '', 3, 'Nutrição e Dietética', NULL, 'capa_6b0f689564ae55.82910965.jpg', 'aluno', 11),
(24, 'Gabriela', 'gabriela@aluno.cps.sp.gov.br', '$2y$10$zjhajswOcl9YJZlNzaU/guNjG6CsBxqHnnYP6UCAbTNB4iHNzJ9bW', '2026-12-02 00:55:15', 'perfil_6b0f6d05ab34c7.59083746.jpg', '', 2, 'Administração', NULL, 'capa_6b0f6d05aca0d9.22270045.jpg', 'aluno', 1),
(25, 'Bruno Cano', 'brunocano@cps.sp.gov.br', '$2y$10$8DdPQJOzyimcDV4LdGV3sOmTMXPY407PSjd4n7iqGCxIvhzA54UWa', '2026-12-02 01:08:11', 'perfil_6b0f706f37fac8.43359305.jpg', '', NULL, NULL, 'Coordenador de Analises e Desenvolvimento de Sistemas', 'capa_6b0f706f3a7069.31853374.jpg', 'coordenador', 3),
(26, 'Milton', 'milton@cps.sp.gov.br', '$2y$10$BGVJxLruS4NloA7U1gmhGuyNXjjbURToX0GQSSQ4LUmkoNM.BmOvS', '2026-12-02 13:36:30', 'perfil_6b10209283a9e4.42059524.jpg', '', NULL, NULL, 'Coordenador de Nutrição e Dietética', 'capa_6b10209284d780.17462606.jpg', 'coordenador', 11);

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas`
--

CREATE TABLE `vendas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `preco` varchar(50) NOT NULL,
  `local` varchar(100) DEFAULT NULL,
  `legenda` text NOT NULL,
  `midia` varchar(255) DEFAULT NULL,
  `data_criacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `vendas`
--

INSERT INTO `vendas` (`id`, `usuario_id`, `titulo`, `preco`, `local`, `legenda`, `midia`, `data_criacao`) VALUES
(25, 22, 'Sanduíche Quente', 'R$ 12,00', 'primeiro andar', 'Delicioso sanduíche prensado com pão de forma dourado, recheado com muito queijo derretido, presunto, tomate fresco e alface crocante, acompanhado de batatas rústicas temperadas. Perfeito para o lanche do recreio!', '../uploads/venda_6afd0149117a37.40518478.webp', '2026-11-17 22:37:13'),
(27, 22, 'Brigadeiro Tradicional', 'R$ 4,00', 'primeiro andar', 'Delicioso brigadeiro caseiro de chocolate bem cremoso, coberto com bastante granulado e feito com muito carinho para adoçar o seu intervalo na escola!', '../uploads/venda_6afd022d1372b1.23014625.webp', '2026-11-17 22:41:01'),
(28, 18, 'Torta de Limão Individual', 'R$ 8,00', 'patio', 'Deliciosa torta artesanal com merengue tostado! Feito com carinho', '../uploads/venda_6afd03e32a5e16.97651257.webp', '2026-11-17 22:48:19'),
(35, 23, 'Morango do Amor', 'R$ 6,00', '1º andar', 'Morango fresquinho com cobertura crocante e brilhante, recheado com creme de ninho. 🍓✨ Casquinha que estala na primeira mordida e recheio cremoso por dentro. Feito hoje, unidades limitadas. Garanta o seu antes que acabe!', '../uploads/venda_6b0f6b88a1d5e0.88829719.jpg', '2026-12-01 21:51:20'),
(36, 24, 'Brownie Artesanal de Chocolate', 'R$ 7,00', '1º andar', 'Brownie artesanal com casquinha crocante e craquelada por fora e interior macio e úmido. 🍫 Feito com chocolate de verdade, bem intenso e na medida certa de doce. Feito hoje, fresquinho! Garanta o seu pedaço antes que acabe.', '../uploads/venda_6b0f6d905fc0e3.71755522.jpg', '2026-12-01 22:00:00');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sugestao_id` (`sugestao_id`);

--
-- Índices de tabela `comunicados`
--
ALTER TABLE `comunicados`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `curso_id` (`curso_id`);

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo_coordenador` (`codigo_coordenador`),
  ADD UNIQUE KEY `codigo_aluno` (`codigo_aluno`);

--
-- Índices de tabela `curtidas`
--
ALTER TABLE `curtidas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `curtida_unica` (`sugestao_id`,`usuario_id`);

--
-- Índices de tabela `favoritos_vendas`
--
ALTER TABLE `favoritos_vendas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unico_favorito` (`venda_id`,`usuario_id`);

--
-- Índices de tabela `mensagens`
--
ALTER TABLE `mensagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `remetente_id` (`remetente_id`),
  ADD KEY `destinatario_id` (`destinatario_id`);

--
-- Índices de tabela `sugestoes`
--
ALTER TABLE `sugestoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_usuarios_cursos` (`curso_id`);

--
-- Índices de tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT de tabela `comunicados`
--
ALTER TABLE `comunicados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `curtidas`
--
ALTER TABLE `curtidas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `favoritos_vendas`
--
ALTER TABLE `favoritos_vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `mensagens`
--
ALTER TABLE `mensagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de tabela `sugestoes`
--
ALTER TABLE `sugestoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`sugestao_id`) REFERENCES `sugestoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `comunicados`
--
ALTER TABLE `comunicados`
  ADD CONSTRAINT `comunicados_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `comunicados_ibfk_2` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`);

--
-- Restrições para tabelas `mensagens`
--
ALTER TABLE `mensagens`
  ADD CONSTRAINT `mensagens_ibfk_1` FOREIGN KEY (`remetente_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `mensagens_ibfk_2` FOREIGN KEY (`destinatario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_usuarios_cursos` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`);

--
-- Restrições para tabelas `vendas`
--
ALTER TABLE `vendas`
  ADD CONSTRAINT `vendas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
