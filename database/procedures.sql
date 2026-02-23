-- Esta procedure insere um cupom e atribui a clientes com mais de 5 pedidos 
entregues
CREATE OR REPLACE PROCEDURE aplicar_cupom_10pct()
LANGUAGE plpgsql AS
$$
DECLARE
rec RECORD;
novo_cupom UUID;
BEGIN-- criar cupom geral
INSERT INTO cupom(codigo, descricao, percentual, ativo, data_validade)
VALUES (concat('CUPOM10_', to_char(now(),'YYYYMMDDHH24MI')),
'10% de desconto para clientes fieis', 10.00, TRUE, now()::date +
INTERVAL '30 days')
RETURNING id_cupom INTO novo_cupom;
FOR rec IN
SELECT c.id_cliente, COUNT(p.*) as pedidos
FROM cliente c
JOIN pedido p ON p.id_cliente = c.id_cliente AND p.status = 'entregue'
GROUP BY c.id_cliente
HAVING COUNT(p.*) > 5
LOOP
INSERT INTO cupom_cliente(id_cupom, id_cliente)
VALUES (novo_cupom, rec.id_cliente);
END LOOP;
END;
$$;