# Sistema de Gestão para Clínica Odontológica
## Projeto Final - Disciplina de Banco de Dados (PostgreSQL)

Este repositório contém a documentação e a estrutura do banco de dados desenvolvido para informatizar o atendimento e a gestão de pacientes de uma clínica odontológica.

---

## 📌 Contexto do Projeto
O sistema permite o agendamento de consultas, o registro de atendimentos realizados e o controle detalhado de profissionais e pacientes. 
* **Escopo:** Focado na parte operacional de atendimento.
* **Fora de Escopo:** Gestão financeira e faturamento.

---

## 🗂️ Dicionário de Dados

### 1. Tabela: `paciente`
Armazena informações cadastrais dos clientes.

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | PRIMARY KEY - gerado automaticamente |
| `nome_completo` | VARCHAR(100) | Sim | NOT NULL |
| `cpf` | VARCHAR(11) | Sim | NOT NULL, UNIQUE (somente dígitos) |
| `data_nascimento` | DATE | Sim | NOT NULL, CHECK (menor que data atual) |
| `telefone` | VARCHAR(20) | Sim | NOT NULL |
| `email` | VARCHAR(100) | Não | UNIQUE quando informado |
| `endereco` | VARCHAR(200) | Não | |

### 2. Tabela: `dentista`
Dados dos profissionais da clínica.

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | PRIMARY KEY - gerado automaticamente |
| `nome_completo` | VARCHAR(100) | Sim | NOT NULL |
| `cpf` | VARCHAR(11) | Sim | NOT NULL, UNIQUE (somente dígitos) |
| `cro` | VARCHAR(20) | Sim | NOT NULL, UNIQUE (registro profissional) |
| `especialidade` | VARCHAR(80) | Sim | NOT NULL |
| `email` | VARCHAR(100) | Não | UNIQUE quando informado |

### 3. Tabela: `horario_atendimento`
Gerencia a disponibilidade dos dentistas. Possui `ON DELETE CASCADE` vinculado ao dentista.

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | PRIMARY KEY |
| `id_dentista` | INT | Sim | FK → dentista(id) ON DELETE CASCADE |
| `dia_semana` | VARCHAR(15) | Sim | ex: 'Segunda', 'Terca' |
| `hora_inicio` | TIME | Sim | NOT NULL |
| `hora_fim` | TIME | Sim | NOT NULL, CHECK (hora_fim > hora_inicio) |

### 4. Tabela: `consulta`
Registro de agendamentos. Impede a exclusão de paciente ou dentista com vínculos (`ON DELETE RESTRICT`).

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | PRIMARY KEY |
| `id_paciente` | INT | Sim | FK → paciente(id) ON DELETE RESTRICT |
| `id_dentista` | INT | Sim | FK → dentista(id) ON DELETE RESTRICT |
| `data_consulta` | TIMESTAMP | Sim | NOT NULL |
| `status` | VARCHAR(20) | Sim | ex: 'agendada', 'realizada', 'cancelada' |
| `descricao_atendimento`| TEXT | Não | Preenchido após a consulta |
| `prescricao` | TEXT | Não | |

### 5. Tabela: `procedimento`
Catálogo de serviços oferecidos pela clínica.

| Campo | Tipo | Obrigatório | Restrições / Observações |
| :--- | :--- | :--- | :--- |
| `id` | SERIAL | Sim | PRIMARY KEY - gerado automaticamente |
| `nome` | VARCHAR(100) | Sim | NOT NULL, UNIQUE |
| `descricao` | TEXT | Não | |
| `duracao_media_min` | INT | Sim | NOT NULL, CHECK (valor > 0) |

### 6. Tabela: `consulta_procedimento` (Associativa N:N)
Relaciona múltiplos procedimentos a uma consulta.
* **Chave Composta:** PRIMARY KEY (id_consulta, id_procedimento).
* Se a consulta for excluída, o vínculo é removido (`CASCADE`).
* Se o procedimento já foi usado, ele não pode ser excluído (`RESTRICT`).

---

## 🚀 Requisitos do Script SQL
O script deve ser entregue em arquivo único e conter obrigatoriamente:

1. **Carga de Dados:** Mínimo de 10 registros coerentes por tabela.
2. **Índices:** Mínimo de 2 (ex: busca por CPF ou data), devidamente justificados.
3. **Manipulação (DML):**
    * 3 comandos `UPDATE` com `WHERE`.
    * 3 comandos `DELETE` com `WHERE`.
4. **Relatórios Obrigatórios:**
    * Quantidade de consultas por especialidade.
    * Ranking de consultas por dentista (decrescente).
    * Pacientes com maior número de consultas.
    * **VIEW:** Lista detalhada de consultas ordenada por data.
    * Média de consultas por dentista (usando subconsulta).

---

## 📅 Prazo de Entrega
* **Data:** 30/03 às 10h.
* **Local:** Repositório GitHub com Modelos Conceitual, Lógico e Script SQL.