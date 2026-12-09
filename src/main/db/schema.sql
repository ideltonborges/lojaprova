DROP TABLE IF EXISTS pedido_item;
DROP TABLE IF EXISTS pedido;
DROP TABLE IF EXISTS produto;
DROP TABLE IF EXISTS usuario;

CREATE TABLE usuario (
    id    BIGSERIAL PRIMARY KEY,
    nome  VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(100) NOT NULL,
    ativo BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE produto (
    id        BIGSERIAL PRIMARY KEY,
    nome      VARCHAR(120)  NOT NULL,
    descricao VARCHAR(500),
    preco     NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    ativo     BOOLEAN       NOT NULL DEFAULT TRUE
);

CREATE TABLE pedido (
    id         BIGSERIAL PRIMARY KEY,
    usuario_id BIGINT        NOT NULL REFERENCES usuario(id),
    data_hora  TIMESTAMP     NOT NULL DEFAULT NOW(),
    total      NUMERIC(12,2) NOT NULL
);

CREATE TABLE pedido_item (
    id             BIGSERIAL PRIMARY KEY,
    pedido_id      BIGINT        NOT NULL REFERENCES pedido(id) ON DELETE CASCADE,
    produto_id     BIGINT        NOT NULL REFERENCES produto(id),
    quantidade     INT           NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL
);

INSERT INTO usuario (nome, email, senha) VALUES
 ('Carlos Lima', 'carlos@email.com', '123456'),
 ('Ana Beatriz Santos', 'ana@email.com', '123456');

INSERT INTO produto (nome, descricao, preco) VALUES
 ('Notebook', 'Notebook de alta performance com processador rápido e tela full HD.', 3500.00),
 ('Mouse', 'Mouse óptico ergonômico e sem fio.', 80.00),
 ('Teclado Mecânico', 'Teclado mecânico RGB com switches de alta durabilidade.', 250.00),
 ('Monitor', 'Monitor ultrawide de 29 polegadas com painel IPS.', 1200.00),
 ('Headset', 'Headset surround 7.1 com isolamento acústico.', 180.00);