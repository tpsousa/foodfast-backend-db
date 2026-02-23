CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE TABLE restaurante (
id_restaurante UUID PRIMARY KEY DEFAULT gen_random_uuid(),
nome TEXT NOT NULL,
endereco_principal TEXT
);
CREATE TABLE cliente (
id_cliente UUID PRIMARY KEY DEFAULT gen_random_uuid(),
nome TEXT NOT NULL,
email TEXT UNIQUE,
telefone TEXT,
data_cadastro TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE endereco (
id_endereco UUID PRIMARY KEY DEFAULT gen_random_uuid(),
id_cliente UUID NOT NULL REFERENCES cliente(id_cliente) ON DELETE CASCADE,
rua TEXT NOT NULL,
numero TEXT,
cidade TEXT NOT NULL,
cep VARCHAR(10),
complemento TEXT
);
CREATE TABLE entregador (
id_entregador UUID PRIMARY KEY DEFAULT gen_random_uuid(),
nome TEXT NOT NULL,
veiculo TEXT,
disponivel BOOLEAN DEFAULT TRUE
);
CREATE TABLE item_cardapio (
id_item UUID PRIMARY KEY DEFAULT gen_random_uuid(),
id_restaurante UUID NOT NULL REFERENCES restaurante(id_restaurante),
nome TEXT NOT NULL,
descricao TEXT,
preco NUMERIC(8,2) NOT NULL,
ativo BOOLEAN DEFAULT TRUE
);
CREATE TABLE ingrediente (
id_ingrediente UUID PRIMARY KEY DEFAULT gen_random_uuid(),
nome TEXT NOT NULL UNIQUE,
unidade_medida VARCHAR(20)
);
CREATE TABLE estoque (
id_estoque UUID PRIMARY KEY DEFAULT gen_random_uuid(),
id_restaurante UUID NOT NULL REFERENCES restaurante(id_restaurante),
id_ingrediente UUID NOT NULL REFERENCES ingrediente(id_ingrediente),
quantidade NUMERIC(12,3) NOT NULL DEFAULT 0,
UNIQUE (id_restaurante, id_ingrediente)
);
CREATE TABLE receita (
id_receita UUID PRIMARY KEY DEFAULT gen_random_uuid(),
id_item UUID NOT NULL REFERENCES item_cardapio(id_item),
id_ingrediente UUID NOT NULL REFERENCES ingrediente(id_ingrediente),
qtd_por_unidade NUMERIC(10,3) NOT NULL
);
CREATE TABLE pedido (
id_pedido UUID PRIMARY KEY DEFAULT gen_random_uuid(),
id_restaurante UUID NOT NULL REFERENCES restaurante(id_restaurante),
id_cliente UUID NOT NULL REFERENCES cliente(id_cliente),
id_endereco UUID NOT NULL REFERENCES endereco(id_endereco),
id_entregador UUID REFERENCES entregador(id_entregador),
data_pedido TIMESTAMP WITH TIME ZONE DEFAULT now(),
status VARCHAR(20) DEFAULT ’criado’
CHECK (status IN (’criado’,’confirmado’,’preparando’,
’pronto’,’em_transporte’,’entregue’,’cancelado’)),
valor_subtotal NUMERIC(10,2) DEFAULT 0,
valor_desconto NUMERIC(10,2) DEFAULT 0,
valor_total NUMERIC(10,2) DEFAULT 0,
forma_pagamento VARCHAR(20)
);