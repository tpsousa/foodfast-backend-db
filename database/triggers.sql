CREATE OR REPLACE FUNCTION recalcular_totais_pedido()
RETURNS TRIGGER AS $$
DECLARE
soma NUMERIC := 0;
BEGIN
SELECT COALESCE(SUM(quantidade * preco_unitario),0)
INTO soma FROM pedido_item WHERE id_pedido = NEW.id_pedido;
UPDATE pedido
SET valor_subtotal = soma,
valor_total = soma- COALESCE(valor_desconto,0)
WHERE id_pedido = NEW.id_pedido;
RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_recalc_totais
AFTER INSERT OR UPDATE OR DELETE ON pedido_item
FOR EACH ROW EXECUTE FUNCTION recalcular_totais_pedido();
CREATE OR REPLACE FUNCTION confirmar_pedido(p_id_pedido UUID)
RETURNS VOID AS $$
DECLARE
rec RECORD;
BEGIN
FOR rec IN
SELECT r.id_ingrediente, SUM(r.qtd_por_unidade * pi.quantidade) AS
total_necessario,
p.id_restaurante
FROM pedido_item pi
JOIN receita r ON r.id_item = pi.id_item
JOIN pedido p ON p.id_pedido = pi.id_pedido
WHERE pi.id_pedido = p_id_pedido
GROUP BY r.id_ingrediente, p.id_restaurante
LOOP
PERFORM 1 FROM estoque e
WHERE e.id_restaurante = rec.id_restaurante
AND e.id_ingrediente = rec.id_ingrediente
AND e.quantidade >= rec.total_necessario;
IF NOT FOUND THEN
RAISE EXCEPTION ’Estoque insuficiente para ingrediente %’, rec.
id_ingrediente;
END IF;
END LOOP;
UPDATE estoque
SET quantidade = quantidade- rec.total_necessario
WHERE id_restaurante = rec.id_restaurante
AND id_ingrediente = rec.id_ingrediente;
UPDATE pedido SET status = ’confirmado’ WHERE id_pedido = p_id_pedido;
END;
$$ LANGUAGE plpgsql;
SELECT ic.nome, SUM(pi.quantidade) AS total_vendido
FROM pedido_item pi
JOIN pedido p ON p.id_pedido = pi.id_pedido
JOIN item_cardapio ic ON ic.id_item = pi.id_item
WHERE p.data_pedido >= now()- INTERVAL ’30 days’
AND p.status <> ’cancelado’
GROUP BY ic.nome
ORDER BY total_vendido DESC
LIMIT 5;
SELECT p.id_restaurante, date(p.data_pedido) AS dia,
SUM(p.valor_total) AS faturamento, COUNT(*) AS pedidos
FROM pedido p
WHERE p.data_pedido >= now()- INTERVAL ’7 days’
AND p.status = ’entregue’
GROUP BY p.id_restaurante, date(p.data_pedido)
ORDER BY p.id_restaurante, dia;