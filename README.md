# Modelagem e Consultas SQL — Vendas

Projeto de banco de dados PostgreSQL com modelagem relacional, chaves, índices, dados de exemplo e consultas analíticas (JOIN, GROUP BY, subconsulta e janela).

## Tecnologias
PostgreSQL 16, SQL, Docker.

## Como executar
```bash
docker compose up -d
docker compose exec db psql -U postgres -d vendas -f /scripts/consultas.sql
```
Os scripts em `sql/` são executados na primeira subida do container.

## Conteúdo
- `01_schema.sql` — tabelas clientes, produtos, pedidos e itens_pedido
- `02_dados.sql` — dados de exemplo
- `consultas.sql` — total por cliente, produtos mais vendidos, ticket médio e ranking
