# 🛒 E-Commerce Database

Modelagem e implementação de banco de dados relacional para um sistema de e-commerce, desenvolvido com **PostgreSQL**.

---

## 📋 Sobre o Projeto

Este projeto simula o banco de dados de uma loja virtual, contemplando o cadastro de clientes, produtos, categorias e o ciclo completo de pedidos. O objetivo é demonstrar boas práticas de modelagem relacional e consultas analíticas com SQL.

---

## 🗂️ Estrutura do Repositório

```
ecommerce-sql/
├── schema.sql    # Criação das tabelas, constraints e índices
├── seed.sql      # Dados de exemplo para testes
├── queries.sql   # Consultas analíticas (relatórios e KPIs)
└── README.md
```

---

## 🧩 Modelo de Dados (ER)

```
clientes
  └── pedidos (1:N)
        └── itens_pedido (1:N)
              └── produtos (N:1)
                    └── categorias (N:1)
```

### Tabelas

| Tabela         | Descrição                                      |
|----------------|------------------------------------------------|
| `clientes`     | Dados dos compradores                          |
| `categorias`   | Classificação dos produtos                     |
| `produtos`     | Catálogo com preço e estoque                   |
| `pedidos`      | Cabeçalho do pedido com status e total         |
| `itens_pedido` | Produtos e quantidades de cada pedido          |

---

## ⚙️ Como Executar

### Pré-requisitos
- [PostgreSQL](https://www.postgresql.org/download/) 13 ou superior

### Passo a passo

```bash
# 1. Conecte ao PostgreSQL
psql -U postgres

# 2. Crie e acesse o banco de dados
CREATE DATABASE ecommerce;
\c ecommerce

# 3. Execute os scripts na ordem
\i schema.sql
\i seed.sql
\i queries.sql
```

---

## 📊 Consultas Disponíveis

As queries em `queries.sql` cobrem os seguintes cenários:

1. **Total de pedidos e receita por status** — visão geral do funil
2. **Clientes com maior gasto total** — ranking dos melhores clientes
3. **Produtos mais vendidos** — por quantidade e receita gerada
4. **Receita por categoria** — análise de desempenho por segmento
5. **Histórico completo de um cliente** — detalhamento individual
6. **Pedidos com múltiplos itens** — análise de carrinho
7. **Produtos com estoque baixo** — alerta de reposição
8. **Receita mensal** — evolução nos últimos 6 meses
9. **Clientes sem pedidos** — identificação de inativos
10. **View de resumo por cliente** — `vw_resumo_clientes`

---

## 🛠️ Tecnologias

- **PostgreSQL 15**
- SQL puro (DDL + DML + DQL)

---

## 📌 Conceitos Aplicados

- Chaves primárias e estrangeiras (`PRIMARY KEY`, `FOREIGN KEY`)
- Restrições de integridade (`CHECK`, `NOT NULL`, `UNIQUE`)
- Relacionamentos `1:N` e `N:N` via tabela associativa
- `JOIN` (INNER, LEFT)
- Agregações com `GROUP BY`, `HAVING`, `SUM`, `COUNT`, `AVG`
- Índices para otimização de consultas
- `VIEW` para encapsulamento de lógica de negócio
- Funções de data (`DATE_TRUNC`, `TO_CHAR`, `INTERVAL`)
