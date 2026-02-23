-- Restaurantes
INSERT INTO restaurante(nome, endereco_principal) VALUES
('FoodFast - Centro','Rua das Flores, 100'),
('FoodFast - Norte','Av. Brasil, 200');-- Clientes
INSERT INTO cliente(nome, email, telefone) VALUES
('Ana Silva','ana.silva@example.com','(98)99999-0001'),
('José Sousa','jose.sousa@example.com','(98)99999-0002');-- Endereços
INSERT INTO endereco(id_cliente, rua, numero, cidade, cep) VALUES
((SELECT id_cliente FROM cliente WHERE nome='Ana Silva'),'Rua A','100','São 
Luís','65000-000'),
((SELECT id_cliente FROM cliente WHERE nome='José Sousa'),'Rua B','200','São 
Luís','65000-001');-- Ingredientes
INSERT INTO ingrediente(nome, unidade_medida) VALUES
('Farinha','kg'),('Queijo','kg'),('Molho','L'),('Carne','kg');-- Estoque para a filial 1
INSERT INTO estoque(id_restaurante, id_ingrediente, quantidade)
SELECT r.id_restaurante, i.id_ingrediente, CASE i.nome WHEN 'Farinha' THEN
50 WHEN 'Queijo' THEN 20 WHEN 'Molho' THEN 30 WHEN 'Carne' THEN 40 END
FROM restaurante r, ingrediente i
WHERE r.nome = 'FoodFast - Centro';-- Itens do cardápio
INSERT INTO item_cardapio(id_restaurante, nome, descricao, preco) VALUES
((SELECT id_restaurante FROM restaurante WHERE nome='FoodFast - 
Centro'),'Hambúrguer','Hambúrguer com queijo',18.50),
((SELECT id_restaurante FROM restaurante WHERE nome='FoodFast - 
Centro'),'Pizza Média','Pizza média calabresa',30.00);-- Receitas (qtd por unidade)
INSERT INTO receita(id_item, id_ingrediente, qtd_por_unidade)
VALUES
((SELECT id_item FROM item_cardapio WHERE nome='Hambúrguer'), (SELECT
id_ingrediente FROM ingrediente WHERE nome='Carne'), 0.200),
((SELECT id_item FROM item_cardapio WHERE nome='Hambúrguer'), (SELECT
id_ingrediente FROM ingrediente WHERE nome='Queijo'), 0.050),
((SELECT id_item FROM item_cardapio WHERE nome='Pizza Média'), (SELECT
id_ingrediente FROM ingrediente WHERE nome='Farinha'), 0.300),
((SELECT id_item FROM item_cardapio WHERE nome='Pizza Média'), (SELECT
id_ingrediente FROM ingrediente WHERE nome='Molho'), 0.100);-- Criar um pedido e itens (exemplo)
INSERT INTO pedido(id_restaurante, id_cliente, id_endereco, forma_pagamento)
VALUES
((SELECT id_restaurante FROM restaurante WHERE nome='FoodFast - Centro'),
(SELECT id_cliente FROM cliente WHERE nome='Ana Silva'), (SELECT id_endereco
FROM endereco WHERE id_cliente = (SELECT id_cliente FROM cliente WHERE
nome='Ana Silva')), 'dinheiro');-- associar itens (pegar id_pedido e id_item gerados)
INSERT INTO pedido_item(id_pedido, id_item, quantidade, preco_unitario)
VALUES (
(SELECT id_pedido FROM pedido ORDER BY data_pedido DESC LIMIT 1),
(SELECT id_item FROM item_cardapio WHERE nome='Hambúrguer' LIMIT 1),
2, 18.50
);