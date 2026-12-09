-- Total vendido por cliente (somente pedidos pagos)
SELECT c.nome, SUM(i.quantidade * i.preco_unitario) AS total
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id AND p.status = 'PAGO'
JOIN itens_pedido i ON i.pedido_id = p.id
GROUP BY c.nome
ORDER BY total DESC;

-- Produtos mais vendidos
SELECT pr.nome, SUM(i.quantidade) AS unidades
FROM produtos pr
JOIN itens_pedido i ON i.produto_id = pr.id
GROUP BY pr.nome
ORDER BY unidades DESC;

-- Ticket médio dos pedidos pagos
SELECT AVG(total_pedido) AS ticket_medio
FROM (
    SELECT SUM(i.quantidade * i.preco_unitario) AS total_pedido
    FROM pedidos p
    JOIN itens_pedido i ON i.pedido_id = p.id
    WHERE p.status = 'PAGO'
    GROUP BY p.id
) pedidos_totais;

-- Ranking de clientes por valor comprado
SELECT c.nome,
       SUM(i.quantidade * i.preco_unitario) AS total,
       RANK() OVER (ORDER BY SUM(i.quantidade * i.preco_unitario) DESC) AS posicao
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
JOIN itens_pedido i ON i.pedido_id = p.id
GROUP BY c.nome;
