INSERT INTO clientes (nome, email, cidade) VALUES
('Ana Souza', 'ana@email.com', 'Brasília'),
('Bruno Lima', 'bruno@email.com', 'Goiânia'),
('Carla Mendes', 'carla@email.com', 'Brasília');

INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Teclado mecânico', 'Periféricos', 350.00, 20),
('Mouse sem fio', 'Periféricos', 180.00, 35),
('Monitor 24pol', 'Monitores', 1200.00, 8);

INSERT INTO pedidos (cliente_id, status) VALUES (1, 'PAGO'), (2, 'PAGO'), (1, 'ABERTO');

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
(1, 1, 1, 350.00), (1, 2, 2, 180.00), (2, 3, 1, 1200.00), (3, 2, 1, 180.00);
