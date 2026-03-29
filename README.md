# Sistema de Gestão para Clínica Odontológica
## Projeto Final - Disciplina de Banco de Dados (PostgreSQL)

[cite_start]Este repositório contém a documentação e a estrutura do banco de dados desenvolvido para informatizar o atendimento e a gestão de pacientes de uma clínica odontológica[cite: 3, 4].

---

## 📌 Contexto do Projeto
[cite_start]O sistema permite o agendamento de consultas, o registro de atendimentos realizados e o controle detalhado de profissionais e pacientes[cite: 5]. 
* [cite_start]**Escopo:** Focado na parte operacional de atendimento[cite: 5].
* [cite_start]**Fora de Escopo:** Gestão financeira e faturamento[cite: 6].

---

## 🗂️ Dicionário de Dados

### 1. Tabela: `paciente`
[cite_start]Armazena informações cadastrais dos clientes[cite: 9].

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | [cite_start]PRIMARY KEY [cite: 10] |
| `nome_completo` | VARCHAR(100) | Sim | [cite_start]NOT NULL [cite: 10] |
| `cpf` | VARCHAR(11) | Sim | [cite_start]UNIQUE (apenas dígitos) [cite: 10] |
| `data_nascimento` | DATE | Sim | [cite_start]CHECK (deve ser menor que a data atual) [cite: 10] |
| `telefone` | VARCHAR(20) | Sim | [cite_start]NOT NULL [cite: 10] |
| `email` | VARCHAR(100) | Não | [cite_start]UNIQUE quando informado [cite: 10] |
| `endereco` | VARCHAR(200) | [cite_start]Não | [cite: 10] |

### 2. Tabela: `dentista`
[cite_start]Dados dos profissionais da clínica[cite: 12].

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | [cite_start]PRIMARY KEY [cite: 13] |
| `nome_completo` | VARCHAR(100) | Sim | [cite_start]NOT NULL [cite: 13] |
| `cpf` | VARCHAR(11) | Sim | [cite_start]UNIQUE (apenas dígitos) [cite: 14] |
| `cro` | VARCHAR(20) | Sim | [cite_start]Registro Profissional (UNIQUE) [cite: 14] |
| `especialidade` | VARCHAR(80) | Sim | [cite_start]NOT NULL [cite: 14] |
| `email` | VARCHAR(100) | Não | [cite_start]UNIQUE quando informado [cite: 14] |

### 3. Tabela: `horario_atendimento`
Gerencia a disponibilidade dos dentistas. [cite_start]Possui `ON DELETE CASCADE` vinculado ao dentista[cite: 17, 18].

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id_dentista` | INT | Sim | [cite_start]FK → dentista(id) [cite: 18] |
| `dia_semana` | VARCHAR(15) | [cite_start]Sim | ex: 'Segunda', 'Terca' [cite: 18] |
| `hora_inicio` | TIME | Sim | [cite_start]NOT NULL [cite: 18] |
| `hora_fim` | TIME | Sim | [cite_start]CHECK (hora_fim > hora_inicio) [cite: 18] |

### 4. Tabela: `consulta`
Registro de agendamentos. [cite_start]Impede a exclusão de paciente ou dentista com vínculos (`ON DELETE RESTRICT`)[cite: 19, 20].

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id_paciente` | INT | Sim | [cite_start]FK → paciente(id) [cite: 22] |
| `id_dentista` | INT | Sim | [cite_start]FK → dentista(id) [cite: 22] |
| `data_consulta` | TIMESTAMP | Sim | [cite_start]NOT NULL [cite: 22] |
| `status` | VARCHAR(20) | [cite_start]Sim | agendada, realizada ou cancelada [cite: 22] |
| `descricao_atendimento`| TEXT | Não | [cite_start]Preenchido após a consulta [cite: 22] |
| `prescricao` | TEXT | [cite_start]Não | [cite: 23] |

### 5. Tabela: `procedimento`
[cite_start]Catálogo de serviços oferecidos[cite: 25].

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | [cite_start]PRIMARY KEY [cite: 26] |
| `nome` | VARCHAR(100) | Sim | [cite_start]UNIQUE [cite: 26] |
| `duracao_media_min` | INT | Sim | [cite_start]CHECK (valor > 0) [cite: 26] |

### 6. Tabela: `consulta_procedimento` (Associativa N:N)
[cite_start]Relaciona múltiplos procedimentos a uma consulta[cite: 28].
* [cite_start]Se a consulta for excluída, o vínculo é removido (`CASCADE`)[cite: 29].
* [cite_start]Se o procedimento já foi usado, ele não pode ser excluído (`RESTRICT`)[cite: 30].

---

## 🚀 Requisitos do Script SQL
[cite_start]O script deve ser entregue em arquivo único e conter obrigatoriamente[cite: 33, 34]:

1. [cite_start]**Carga de Dados:** Mínimo de 10 registros coerentes por tabela[cite: 36].
2. [cite_start]**Índices:** Mínimo de 2 (ex: busca por CPF ou data), devidamente justificados[cite: 39, 41].
3. [cite_start]**Manipulação (DML):** * 3 comandos `UPDATE` com `WHERE`[cite: 42].
    * [cite_start]3 comandos `DELETE` com `WHERE`[cite: 45].
4. **Relatórios Obrigatórios:**
    * [cite_start]Quantidade de consultas por especialidade[cite: 49].
    * [cite_start]Ranking de consultas por dentista (decrescente)[cite: 51].
    * [cite_start]Pacientes com maior número de consultas[cite: 54].
    * [cite_start]**VIEW:** Lista detalhada de consultas ordenada por data[cite: 56, 58].
    * [cite_start]Média de consultas por dentista (usando subconsulta)[cite: 59, 60].

---

## 📅 Prazo de Entrega
* [cite_start]**Data:** 30/03 às 10h[cite: 71].
* [cite_start]**Local:** Repositório GitHub com Modelos Conceitual, Lógico e Script SQL[cite: 63, 66].