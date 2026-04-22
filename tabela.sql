-- ==========================================================
-- PARTE 1: CRIAÇÃO DAS TABELAS (DDL)
-- Aqui definimos a estrutura onde os dados serão guardados.
-- ==========================================================

CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Produto (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    preco DECIMAL(10, 2),
    estoque INT
);

CREATE TABLE Venda (
    id_venda INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    total DECIMAL(10, 2),
    data_venda DATE,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

-- ==========================================================
-- PARTE 2: INSERÇÃO DE DADOS (DML)
-- Populando o banco com informações iniciais.
-- ==========================================================

INSERT INTO Cliente (nome, email) VALUES 
('João Silva', 'joao@email.com'),
('Maria Oliveira', 'maria@email.com'),
('Carlos Souza', 'carlos@email.com'),
('Ana Costa', 'ana@email.com'),
('Bruno Lima', 'bruno@email.com');

INSERT INTO Produto (nome, preco, estoque) VALUES 
('Teclado Gamer', 150.00, 10),
('Mouse Óptico', 80.00, 20),
('Monitor 24p', 900.00, 5),
('Cabo HDMI', 30.00, 50),
('Headset', 200.00, 8);

INSERT INTO Venda (id_cliente, total, data_venda) VALUES 
(1, 150.00, '2026-04-22'),
(2, 900.00, '2026-04-22'),
(3, 80.00, '2026-04-22');

-- ==========================================================
-- PARTE 3: ATUALIZAÇÃO DE DADOS
-- Corrigindo ou alterando informações existentes.
-- ==========================================================

UPDATE Produto SET preco = 165.00 WHERE id_produto = 1;
UPDATE Produto SET estoque = 15 WHERE id_produto = 2;
UPDATE Cliente SET nome = 'João Silva de Souza' WHERE id_cliente = 1;

-- ==========================================================
-- PARTE 4: CONSULTAS (SELECT)
-- Extraindo informações do banco.
-- ==========================================================

-- Listar todos os clientes
SELECT * FROM Cliente;

-- Listar todos os produtos
SELECT * FROM Produto;

-- Listar nome e preço dos produtos
SELECT nome, preco FROM Produto;

-- Listar produtos com preço maior que 100
SELECT * FROM Produto WHERE preco > 100;

-- Listar clientes ordenados pelo nome
SELECT * FROM Cliente ORDER BY nome ASC;

-- ==========================================================
-- PARTE 5: DESAFIO
-- Simulando o processo de uma venda real.
-- ==========================================================

-- 1. Registrando a venda para o cliente 5
INSERT INTO Venda (id_cliente, total, data_venda) 
VALUES (5, 30.00, '2026-04-22');

-- 2. Atualizando o estoque do produto vendido (ex: Cabo HDMI que é o id 4)
UPDATE Produto SET estoque = estoque - 1 WHERE id_produto = 4;