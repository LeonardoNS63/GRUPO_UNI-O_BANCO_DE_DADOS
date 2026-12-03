# GRUPO_UNI-O_BANCO_DE_DADOS

# Sistema de Gestão Escolar — Ensino Médio

## Integrantes do Grupo
* Leonardo Nunes Serpa
* Eduardo Lima
* Miguel Gonçalves
* Bruno Henrique Cezarino
* Alex Farias

---

## Sobre o Projeto
Modelagem e implementação de um banco de dados relacional para controle acadêmico de uma instituição de Ensino Médio, desenvolvido em **MySQL / MariaDB**. O sistema gerencia o cadastro de estudantes, turmas, matrículas e boletins individuais com regras de integridade e automações diretamente no SGBD.

---

## Estrutura do Repositório e Ordem de Execução

Para recriar o banco de dados corretamente, execute os scripts `.sql` na ordem abaixo:

1. **`01_tabelas.sql`** — Criação das tabelas principais (`aluno`, `turma`, `matricula` e `notas`), chaves primárias, estrangeiras e restrições (`UNIQUE` e `CHECK`).
2. **`02_views.sql`** — Criação da visão consolidada `vw_boletim_geral` para consulta de notas, média geral e situação final do aluno.
3. **`03_rotinas.sql`** — Criação dos objetos programáveis:
   * **Function (`fn_calcular_media`):** Calcula a média aritmética das quatro disciplinas a partir do ID da matrícula.
   * **Stored Procedure (`sp_realizar_matricula`):** Valida se o estudante possui status `'Ativo'` antes de efetivar sua matrícula na turma.
   * **Trigger (`trg_criar_boletim_apos_matricula`):** Gera automaticamente o registro correspondente na tabela `notas` assim que uma nova matrícula é inserida.

---

## Como Executar
1. Crie um banco de dados vazio no MySQL / MariaDB:
   ```sql
   CREATE DATABASE ensino_medio;
   USE ensino_medio;
