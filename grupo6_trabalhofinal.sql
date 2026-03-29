CREATE DATABASE mais_sorriso; -- Criação do BD
----------------------
-- Criação das tabelas 
----------------------
CREATE TABLE paciente (
	id SERIAL PRIMARY KEY,
	nome_completo VARCHAR(100) NOT NULL,
	cpf VARCHAR(11) NOT NULL UNIQUE,
	data_nascimento DATE NOT NULL CHECK(data_nascimento < CURRENT_DATE),
	telefone VARCHAR(20) NOT NULL,
	email VARCHAR(100) UNIQUE,
	endereco VARCHAR(200)
);

CREATE TABLE dentista(
	id SERIAL PRIMARY KEY,
	nome_completo VARCHAR(100) NOT NULL,
	cpf VARCHAR(11) NOT NULL UNIQUE,
	cro VARCHAR(20) NOT NULL UNIQUE,
	especialidade VARCHAR(80) NOT NULL,
	email VARCHAR(100) UNIQUE	
);

CREATE TABLE horario_atendimento (
	id SERIAL PRIMARY KEY,
	id_dentista INT NOT NULL,
	dia_semana VARCHAR(15) NOT NULL,
	hora_inicio TIME NOT NULL,
	hora_fim TIME NOT NULL CHECK(hora_fim> hora_inicio), 

	FOREIGN KEY(id_dentista) REFERENCES dentista(id) ON DELETE CASCADE
);

CREATE TABLE consulta(
	id SERIAL PRIMARY KEY,
	id_paciente INT NOT NULL,
	id_dentista INT NOT NULL,
	data_consulta TIMESTAMP NOT NULL,
	status VARCHAR(20) NOT NULL,
	descricao_atendimento TEXT,   -- 67
	prescricao TEXT DEFAULT NULL,  
	
	FOREIGN KEY(id_paciente) REFERENCES paciente(id) ON DELETE RESTRICT,
	FOREIGN KEY(id_dentista) REFERENCES dentista(id) ON DELETE RESTRICT
);

CREATE TABLE procedimento(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL UNIQUE,
	descricao TEXT,
	duracao_media_min INT NOT NULL CHECK(duracao_media_min >0)
);

CREATE TABLE consulta_procedimento (
	id_consulta INT NOT NULL,
	id_procedimento INT NOT NULL,
	PRIMARY KEY (id_consulta,id_procedimento),

	FOREIGN KEY(id_consulta) REFERENCES consulta(id) ON DELETE CASCADE,
	FOREIGN KEY(id_procedimento) REFERENCES procedimento(id) ON DELETE RESTRICT
);
----------------------
-- Criação dos Inserts
----------------------
INSERT INTO paciente (nome_completo, cpf, data_nascimento, telefone, email, endereco)
VALUES
('Carlos Eduardo Silva', '11111111111', '1985-04-12', '(11) 98888-1111', 'carlos.silva@email.com', 'Rua das Flores, 123 - Nova Friburgo/RJ'),
('Ana Júlia Pereira', '22222222222', '1990-08-25', '(21) 97777-2222', 'anajulia@email.com', 'Av. Bom Jardim, 456 - Bom Jardim/RJ'),
('Marcos Antônio Souza', '33333333333', '1978-11-03', '(31) 96666-3333', 'marcos.souza@email.com', 'Rua do Ouro, 789 - Nova Friburgo/RJ'),
('Beatriz Lima Costa', '44444444444', '1995-02-15', '(41) 95555-4444', 'beatriz.costa@email.com', 'Rua XV de Novembro, 321 - Bom Jardim/RJ'),
('Fernando Almeida', '55555555555', '1982-07-30', '(51) 94444-5555', 'fernando.almeida@email.com', 'Av. Borges de Medeiros, 654 - Bom Jardim/RJ'),
('Mariana Ribeiro', '66666666666', '1992-12-05', '(61) 93333-6666', 'mariana.ribeiro@email.com', 'SQS 102 Bloco A - Nova Friburgo/RJ'),
('Rafael Gomes', '77777777777', '1988-09-18', '(71) 92222-7777', 'rafael.gomes@email.com', 'Rua da Graça, 987 - Nova Friburgo/RJ'),
('Juliana Castro', '88888888888', '1998-03-22', '(81) 91111-8888', 'juliana.castro@email.com', 'Av. Boa Viagem, 147 - Nova Friburgo/RJ'),
('Lucas Martins', '99999999999', '1980-05-10', '(85) 90000-9999', 'lucas.martins@email.com', 'Av. Beira Mar, 258 - Teresópolis/RJ'),
('Camila Rocha', '00000000000', '1993-10-28', '(92) 99999-0000', 'camila.rocha@email.com', 'Rua Ponta Negra, 369 - Teresópolis/RJ');


INSERT INTO dentista (nome_completo, cpf, cro, especialidade, email)
VALUES
('Roberto Silva', '11111111111', '12345-RJ', 'Ortodontia', 'roberto.silva@email.com'),
('Carla Mendes', '22222222222', '23456-RJ', 'Implantodontia', 'carla.mendes@email.com'),
('Julio Cesar', '33333333333', '34567-RJ', 'Endodontia', 'julio.cesar@email.com'),
('Amanda Costa', '44444444444', '45678-RJ', 'Odontopediatria', 'amanda.costa@email.com'),
('Felipe Rocha', '55555555555', '56789-RJ', 'Periodontia', 'felipe.rocha@email.com'),
('Fernanda Lima', '66666666666', '67890-RJ', 'Cirurgia Bucomaxilofacial', 'fernanda.lima@email.com'),
('Diego Alves', '77777777777', '78901-RJ', 'Prótese Dentária', 'diego.alves@email.com'),
('Patricia Ribeiro', '88888888888', '89012-RJ', 'Estética Dental', 'patricia.ribeiro@email.com'),
('Marcelo Santos', '99999999999', '90123-RJ', 'Clínica Geral', 'marcelo.santos@email.com'),
('Luciana Ferreira', '00000000000', '01234-RJ', 'Ortodontia', 'luciana.ferreira@email.com');


INSERT INTO horario_atendimento (id_dentista, dia_semana, hora_inicio, hora_fim)
VALUES
(1, 'Segunda-feira', '08:00:00', '12:00:00'),
(10, 'Quarta-feira', '14:00:00', '18:00:00'), 
(2, 'Terça-feira', '09:00:00', '17:00:00'),
(3, 'Sexta-feira', '08:00:00', '14:00:00'),
(4, 'Segunda-feira', '10:00:00', '18:00:00'),
(5, 'Quinta-feira', '13:00:00', '18:00:00'),
(6, 'Quarta-feira', '07:00:00', '13:00:00'),
(7, 'Terça-feira', '14:00:00', '18:00:00'),
(8, 'Sexta-feira', '09:00:00', '18:00:00'),
(9, 'Sábado', '08:00:00', '12:00:00');

INSERT INTO consulta (id_paciente, id_dentista, data_consulta, status, descricao_atendimento, prescricao)
VALUES

(1, 2, '2026-04-10 09:00:00', 'Agendada', NULL, NULL), -- Consultas futuras (Agendadas) -> Não têm descrição nem prescrição ainda
(6, 3, '2026-04-12 08:30:00', 'Agendada', NULL, NULL),
(9, 6, '2026-04-15 13:00:00', 'Agendada', NULL, NULL),
(4, 8, '2026-03-25 16:00:00', 'Agendada', NULL, NULL),

(1, 3, '2025-11-05 10:00:00', 'Realizada', 'Consulta de rotina. Nenhuma cárie detectada.', NULL),
(4, 2, '2025-12-12 14:00:00', 'Realizada', 'Cimentação de coroa provisória no dente 14.', NULL),
(8, 5, '2026-01-10 09:15:00', 'Realizada', 'Tratamento de abscesso periapical. Drenagem realizada com sucesso.', 'Amoxicilina + Clavulanato 875/125mg 12/12h por 7 dias.'),
(2, 8, '2026-01-22 16:30:00', 'Realizada', 'Instalação de contenção fixa inferior pós-tratamento ortodôntico.', NULL),
(6, 1, '2026-02-08 11:00:00', 'Realizada', 'Cirurgia de implante dentário (fase cirúrgica) na região do dente 46.', 'Ibuprofeno 600mg 8/8h por 4 dias. Gelo local nas primeiras 48h.'),
(9, 4, '2026-02-18 15:45:00', 'Realizada', 'Sutura removida após cirurgia de implante. Cicatrização excelente.', NULL),
(5, 7, '2026-03-02 08:00:00', 'Realizada', 'Clareamento caseiro: entrega das moldeiras e das seringas de gel.', NULL),
(7, 9, '2026-03-10 13:20:00', 'Realizada', 'Restauração provisória com cimento de ionômero de vidro', NULL),
(2, 5, '2026-03-20 14:30:00', 'Realizada', 'Limpeza profilática completa e aplicação de flúor.', NULL), -- Consultas Realizadas apenas com descrição (sem remédios)
(7, 7, '2026-03-15 15:00:00', 'Realizada', 'Moldagem inicial para prótese dentária.', NULL),
(8, 9, '2026-03-18 09:45:00', 'Realizada', 'Restauração em resina no dente 36. Paciente relatou leve sensibilidade.', NULL),


(3, 1, '2026-03-22 10:00:00', 'Realizada', 'Tratamento de canal no dente 21 finalizado.', 'Ibuprofeno 400mg 8/8h por 3 dias em caso de dor.'), -- Consultas Realizadas COM descrição e COM prescrição
(5, 4, '2026-03-26 11:15:00', 'Realizada', 'Extração do siso (terceiro molar) inferior direito. Procedimento sem complicações.', 'Amoxicilina 500mg 8/8h por 7 dias. Dipirona 1g se dor.'),

(10, 10, '2026-03-24 17:00:00', 'Falta', 'Paciente não compareceu ao consultório e não justificou.', NULL); -- Paciente faltou


INSERT INTO procedimento (nome, descricao, duracao_media_min)
VALUES
('Avaliação Inicial', 'Consulta de avaliação geral da saúde bucal, anamnese e orçamento inicial.', 20),
('Limpeza (Profilaxia)', 'Remoção de placa bacteriana, raspagem de tártaro, jato de bicarbonato e polimento.', 30),
('Restauração em Resina', 'Tratamento de cárie com remoção de tecido infectado e aplicação de resina composta.', 45),
('Tratamento de Canal', 'Remoção da polpa dentária infectada, limpeza, desinfecção e selamento das raízes.', 90),
('Extração Simples', 'Remoção de elemento dentário comprometido que não exige intervenção cirúrgica complexa.', 40),
('Extração de Siso', 'Procedimento cirúrgico para remoção do terceiro molar (incluso, semi-incluso ou erupcionado).', 60),
('Clareamento a Laser', 'Sessão de clareamento dental de consultório utilizando gel clareador de alta concentração e luz.', 60),
('Implante Dentário', 'Fase cirúrgica para instalação de pino de titânio no osso maxilar/mandibular.', 120),
('Instalação de Aparelho', 'Colagem dos bráquetes, bandas e instalação do fio ortodôntico inicial.', 60),
('Manutenção Ortodôntica', 'Consulta mensal para ajuste da tensão do aparelho, troca de fios e ligaduras elásticas.', 30);

INSERT INTO consulta_procedimento (id_consulta, id_procedimento)
VALUES
(1, 1), -- Consulta 1: Paciente fez Avaliação Inicial (1) e já aproveitou para fazer a Limpeza (2)
(1, 2),

(2, 10), -- Consulta 2: Paciente foi apenas para Manutenção Ortodôntica (10)

(3, 6), -- Consulta 3: Extração de Siso (6)

(5, 1), -- Consulta 5: Paciente fez Avaliação Inicial (1)

(7, 8), -- Consulta 7: Consulta voltada para Implante Dentário (8)

(8, 3), -- Consulta 8: Paciente tratou uma cárie com Restauração (3) e fez Limpeza (2)
(8, 2),

(9, 4), -- Consulta 9: Tratamento de Canal (4)

(10, 7); -- Consulta 10: Sessão de Clareamento a Laser (7)


--------------------------------------------
-- Índice e 3 Queries opcionais (Consulta 6)
--------------------------------------------

-- Query 1 (com índice)
-- Existe uma busca pelo CPF, então PRECISA de índice pq é uma busca direta muito usada 

CREATE INDEX idx_paciente_cpf ON paciente(cpf);

SELECT c.*
FROM consulta c
JOIN paciente p ON c.id_paciente = p.id
WHERE p.cpf = '22222222222';

-- Query 2 (com índice)
-- Tá fazendo uma consulta por dentista + data, 
-- então PRECISA de índice pq é uma busca de filtro + ordenação

CREATE INDEX idx_consulta_dentista_data 
ON consulta(id_dentista, data_consulta);

SELECT *
FROM consulta
WHERE id_dentista = 1
AND data_consulta BETWEEN '2026-01-01' AND '2026-12-31'
ORDER BY data_consulta;

-- Query 3 (sem a necessidade do índice)
-- É uma listagem geral, ou seja, não precisa de índice...
-- é um uso bem mais simples tipo relatório

SELECT 
p.nome_completo AS paciente,
d.nome_completo AS dentista,
c.data_consulta,
c.status
FROM consulta c
JOIN paciente p ON c.id_paciente = p.id
JOIN dentista d ON c.id_dentista = d.id
ORDER BY c.data_consulta DESC;

----------------------------------------------
-- UPDATE — mínimo de 3 atualizações com WHERE
----------------------------------------------

UPDATE consulta
SET status = 'Cancelada'
WHERE id = 2;

UPDATE paciente
SET nome_completo = 'Juliana Castro da Silva'
WHERE id = 8;

UPDATE horario_atendimento
SET dia_semana = 'Quarta-feira'
WHERE id = 1;


-------------------------------------------
-- DELETE — mínimo de 3 exclusões com WHERE
-------------------------------------------

DELETE FROM consulta  -- CONSULTAS CANCELADAS DELETADAS DO REGISTRO
WHERE status = 'Cancelada';

DELETE FROM horario_atendimento --- NÃO TEM MAIS CONSULTA AOS SÁBADOS
WHERE dia_semana = 'Sábado';

DELETE FROM consulta_procedimento -- CLIENTE FALTOU
WHERE id_consulta = 10  AND id_procedimento = 7;

--------------
-- Consulta 1
--------------
-- juntar as informações dos dentistas com a nossa agenda de consultas usando o INNER JOIN. 
-- usar o WHERE para pegar só o status 'Realizada'. 
-- GROUP BY para agrupar as especialidades, e COUNT para contar quantas consultas cada uma dessas áreas finalizou.

SELECT
    d.especialidade, 
    COUNT(c.id) AS totalconsultas_realizadas
FROM dentista d
INNER JOIN consulta c ON d.id = c.id_dentista
WHERE c.status = 'Realizada'
GROUP BY d.especialidade;

-------------
-- Consulta 2
-------------
/* Pego o nome do dentista da tabela dentista.
Conto quantas linhas existem na tabela consulta para cada dentista (usando o COUNT(*)).
Uso JOIN para ligar as duas tabelas pela chave id.
Agrupo por dentista com GROUP BY.
Ordeno do maior número de consultas para o menor (DESC).*/

SELECT 
    d.nome_completo,
    COUNT(*) AS quantidade_consultas
FROM 
    dentista d
JOIN 
    consulta c ON d.id = c.id_dentista
GROUP BY 
    d.nome_completo
ORDER BY 
    quantidade_consultas DESC;

-------------
-- Consulta 3
-------------

-- conta quantas consultas cada paciente (por id e nome) tiveram
-- agrupando e ordenando de forma decrescente
-- uso do LEFT JOIN pra garantir que pegue até quem não teve consulta

SELECT p.id, p.nome_completo AS paciente,
COUNT(c.id) AS total_consultas
FROM paciente p
LEFT JOIN consulta c ON p.id = c.id_paciente
GROUP BY p.id, p.nome_completo
ORDER BY total_consultas DESC;

-------------
-- Consulta 4
-------------
/* Crie uma VIEW com os campos: id_consulta, nome_paciente, nome_dentista,
data_consulta, status e procedimentos_realizados. Ordene em ordem decrescente pela data
da consulta. Utilize JOIN entre as tabelas necessárias.

O STRING_AGG() é uma função que agrupar os procedimentos em um texto para evitar repetição de consultas.
A view agrupa o id da consulta, nome do paciente, nome do dentista, data e status da consulta para
exibí-los também.*/
CREATE VIEW vw_consultas_por_data AS 
SELECT
    con.id AS id_consulta, 
    pac.nome_completo AS nome_paciente,
    den.nome_completo AS nome_dentista,
    con.data_consulta, 
    con.status, 
    STRING_AGG(pro.nome, ', ' ORDER BY pro.nome) AS procedimentos_realizados 
FROM consulta con
INNER JOIN paciente pac ON (con.id_paciente = pac.id)
INNER JOIN dentista den ON (con.id_dentista = den.id)
INNER JOIN consulta_procedimento cp ON (con.id = cp.id_consulta)
INNER JOIN procedimento pro ON (cp.id_procedimento = pro.id)
GROUP BY
    con.id, 
    pac.nome_completo, 
    den.nome_completo, 
    con.data_consulta, 
    con.status
ORDER BY con.data_consulta DESC;

SELECT * FROM vw_consultas_por_data;

-------------
-- Consulta 5
-------------
/* Subconsulta: Filtra apenas as consultas com status 'Realizada', 
     agrupa por dentista e conta o total de atendimentos de cada um.
   Consulta Principal: Recebe os totais gerados pela subconsulta e 
     utiliza a função AVG para calcular a média geral de consultas por médico.*/

SELECT AVG(consulta_por_dentista)  as media_consulta_realizada_por_medico
from (select id_dentista, COUNT(id) AS consulta_por_dentista
		from consulta 
		WHERE status = 'Realizada'
		GROUP BY id_dentista);
