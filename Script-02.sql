-- Estrutura básica de junções

SELECT * FROM loja.clientes
SELECT * FROM loja.pedidos

SELECT nome, quantidade
FROM loja.clientes, loja.pedidos
WHERE loja.clientes.id_cliente = loja.pedidos.id_cliente;

SELECT nome, quantidade
FROM loja.clientes
INNER JOIN loja.pedidos ON loja.clientes.id_cliente = loja.pedidos.id_cliente;

SELECT c.nome, c.id_cliente, p.quantidade, p.id_cliente
FROM loja.clientes c
INNER JOIN loja.pedidos p ON c.id_cliente = p.id_cliente;


-- Retorne id, nome e estado do cliente, id e quantidade do pedido de todos os clientes que fizeram pedido
-- Orderne pelo id do cliente

SELECT c.id_cliente, c.nome, c.estado, p.quantidade, p.id_pedido
FROM loja.clientes c
INNER JOIN loja.pedidos p ON c.id_cliente = p.id_cliente
ORDER BY c.id_cliente;


-- Retorne id, nome e estado do cliente, id e quantidade do pedido de todos os clientes, 
-- independente de ter feito ou não pedido
-- Orderne pelo id do cliente

SELECT c.id_cliente, c.nome, c.estado, p.quantidade, p.id_pedido
FROM loja.clientes c
LEFT JOIN loja.pedidos p ON c.id_cliente = p.id_cliente
ORDER BY c.id_cliente;


-- Preenchendo o campo nulo na query anterior

SELECT 
    c.id_cliente, 
    c.nome, 
    c.estado, 
    CASE 
        WHEN p.quantidade IS NULL THEN 'sem pedido' 
        ELSE CAST(p.quantidade AS VARCHAR) 
    END AS quantidade,
    CASE 
        WHEN p.id_pedido IS NULL THEN 'sem pedido' 
        ELSE CAST(p.id_pedido AS VARCHAR) 
    END AS id_pedido
FROM loja.clientes c
LEFT JOIN loja.pedidos p ON c.id_cliente = p.id_cliente
ORDER BY c.id_cliente;


-- Busca dados combinados de clientes e pedidos
-- Tabela principal: pedidos (apelido "p")

SELECT c.id_cliente, c.nome, c.estado, p.quantidade, p.id_pedido
FROM loja.pedidos p 
LEFT JOIN loja.clientes c ON c.id_cliente = p.id_cliente
ORDER BY c.id_cliente;