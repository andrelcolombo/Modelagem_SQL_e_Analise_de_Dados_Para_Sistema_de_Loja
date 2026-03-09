# 📊 Sistema de Loja: Modelagem SQL e Análise de Dados

Este projeto apresenta a criação e manipulação de um banco de dados relacional para um cenário de e-commerce utilizando **PostgreSQL**. O foco principal é demonstrar competências em **Integridade Referencial**, **Estruturação de Schemas** e técnicas de **Joins**.

---

## 🏗️ Estrutura do Banco de Dados

O projeto é dividido em dois scripts principais que cobrem desde a infraestrutura até a extração de inteligência:

### 1. Definição e Carga (DDL/DML) - `Script-01.sql`
Este script estabelece a fundação do banco de dados:
* **Organização por Schema**: Criação do schema `loja` para separação lógica dos objetos.
* **Modelagem de Tabelas**: Implementação das entidades `clientes`, `produtos` e `pedidos`.
* **Integridade Referencial (IR)**: Uso de `FOREIGN KEY` para garantir que um pedido só exista se houver um cliente e produto válidos.
* **Laboratório de Testes**: Criação da tabela `pedidos_sem_ir` para demonstrar o comportamento de dados inconsistentes (registros órfãos e nulos) quando não há restrições de chave.

### 2. Consultas e Relatórios (DQL) - `Script-02.sql`
Foco em transformar dados brutos em informações úteis:
* **Joins Multi-tabela**: Uso de `INNER JOIN` para filtrar apenas transações completas e `LEFT JOIN` para auditoria de clientes sem pedidos.
* **Tratamento de Dados**: Utilização de `CASE WHEN` e `CAST` para converter valores nulos em mensagens amigáveis ("sem pedido") em relatórios de saída.
* **Otimização de Query**: Uso de aliases (apelidos) para tornar as consultas mais limpas e performáticas.

---

## 🔍 Conceitos Demonstrados

### 🔗 Integridade de Dados
A comparação entre as tabelas de pedidos mostra a importância das *constraints*. Na tabela sem integridade, permitimos a inserção de IDs inexistentes (ex: ID 123), o que comprometeria qualquer relatório gerencial.

### 🔄 Manipulação de Joins
Demonstrei a flexibilidade do SQL para diferentes necessidades de negócio:
* **Visão de Vendas**: Apenas o que foi vendido (`INNER JOIN`).
* **Visão de Marketing**: Quais clientes ainda não converteram compras (`LEFT JOIN`).

---

## 🚀 Como Executar

1. Clone o repositório.
2. Certifique-se de ter o **PostgreSQL** instalado e um banco de dados ativo.
3. Execute o arquivo `Script-01.sql` para criar a estrutura e popular os dados.
4. Explore as análises contidas no `Script-02.sql` para ver os resultados dos joins.
