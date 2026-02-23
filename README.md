# FoodFast

Sistema de gestão de pedidos para restaurantes delivery com múltiplas filiais, desenvolvido utilizando PostgreSQL.

## Sobre o Projeto

O FoodFast é um sistema de banco de dados projetado para gerenciar todo o fluxo de pedidos em um ambiente de delivery. Ele centraliza informações como clientes, cardápio, pedidos, estoque e entregas, garantindo consistência e integridade dos dados.

O sistema utiliza recursos avançados do PostgreSQL, como constraints, triggers e funções, para automatizar regras de negócio e manter a integridade das operações.

## Funcionalidades

- Cadastro de clientes, endereços e entregadores  
- Gerenciamento de cardápio e receitas  
- Controle de estoque por filial  
- Criação e acompanhamento de pedidos  
- Aplicação de cupons de desconto  
- Geração de relatórios e consultas analíticas  

## Tecnologias Utilizadas

- PostgreSQL  
- SQL (DDL e DML)  
- PL/pgSQL (funções, triggers e procedures)  

## Modelagem do Sistema

O sistema é composto pelas seguintes entidades principais:

- Restaurante  
- Cliente  
- Endereço  
- Item do Cardápio  
- Ingrediente  
- Estoque  
- Pedido  
- Pedido_Item  
- Cupom  

## Estrutura do Projeto

- `schema.sql` — Criação das tabelas e estrutura do banco  
- `functions.sql` — Funções e lógica de negócio  
- `triggers.sql` — Triggers para automação  
- `queries.sql` — Consultas e relatórios  
- `docs/` — Modelos e documentação (MER, lógico e físico)  

## Principais Recursos Implementados

### Triggers

- Recalcular automaticamente o valor total do pedido ao inserir, atualizar ou remover itens  

### Funções

- Atualização automática de totais de pedidos  
- Validação de estoque antes da confirmação  

### Consultas

- Top 5 itens mais vendidos  
- Faturamento diário por filial  

## Objetivos do Projeto

- Modelar um problema real utilizando banco de dados relacional  
- Aplicar conceitos de integridade referencial  
- Utilizar JOINs, agregações, subconsultas e CTEs  
- Trabalhar com transações e concorrência  
- Analisar desempenho com EXPLAIN ANALYZE  

## Boas Práticas Aplicadas

- Uso de índices para otimização de consultas  
- Evitar SELECT * em operações críticas  
- Controle de concorrência com transações  
- Separação de responsabilidades entre tabelas e funções  

## Autor

Thiago Sousa
2025