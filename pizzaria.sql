CREATE TABLE TB_CLIENTE
(
    id_cliente INT NOT NULL PRIMARY KEY,
    nome_cliente VARCHAR(100),
    cpf_cliente INTEGER,
    endereco_cliente VARCHAR(100)
);

CREATE TABLE TB_PEDIDO
(
    id_pedido INT NOT NULL PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_hora_pedido TIMESTAMP,
    CONSTRAINT tb_pedido_id_cliente_fk FOREIGN KEY(id_cliente)
        REFERENCES TB_CLIENTE(id_cliente)
);

CREATE TABLE TB_PIZZA
(
    id_pizza INT NOT NULL PRIMARY KEY,
    nome_pizza VARCHAR(100),
    preco_pizza NUMBER(10,2),
    salagoria VARCHAR(100)
);

CREATE TABLE TB_PEDIDO_PIZZA
(
    id_pedido INT NOT NULL,
    id_pizza INT NOT NULL,
    quantitade INT NOT NULL,
    CONSTRAINT tb_pedido_pizza_id_pedido_fk FOREIGN KEY(id_pedido)
        REFERENCES TB_PEDIDO(id_pedido),
    CONSTRAINT tb_pedido_pizza_id_pizza_fk FOREIGN KEY(id_pizza)
        REFERENCES TB_PIZZA(id_pizza)
);

CREATE TABLE TB_CONTATO
(
    id_cliente INT NOT NULL,
    email_cliente VARCHAR(100),
    telefone INTEGER,
    CONSTRAINT tb_contato_id_cliente_fk FOREIGN KEY(id_cliente)
        REFERENCES TB_CLIENTE(id_cliente)
);

CREATE TABLE TB_INGREDIENTE
(
    id_ingrediente INT NOT NULL PRIMARY KEY,
    nome_ingrediente VARCHAR(100)
);

CREATE TABLE TB_PIZZA_COMPOSICAO
(
    id_pizza INT NOT NULL,
    id_ingrediente INT NOT NULL,
    CONSTRAINT tb_pizza_composicao_id_pizza_fk FOREIGN KEY(id_pizza)
        REFERENCES TB_PIZZA(id_pizza),
    CONSTRAINT tb_pizza_composicao_id_ingrediente_fk FOREIGN KEY(id_ingrediente)
        REFERENCES TB_INGREDIENTE(id_ingrediente)
);

CREATE TABLE TB_LOGIN
(
    id_cliente INT NOT NULL,
    login VARCHAR(100),
    senha VARCHAR(100),
    CONSTRAINT tb_login_id_cliente_pk PRIMARY KEY(id_cliente),
    CONSTRAINT tb_login_id_cliente_fk FOREIGN KEY(id_cliente)
        REFERENCES TB_CLIENTE(id_cliente)
);





