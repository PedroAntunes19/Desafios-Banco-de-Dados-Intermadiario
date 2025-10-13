CREATE DATABASE Loja;
USE Loja;

-- Criar tabela Categoria
CREATE TABLE Categoria
(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL
);

-- Criar tabela Produto
CREATE TABLE Produto
(
    ID INT PRIMARY KEY NOT NULL,
    Nome VARCHAR(200) NOT NULL,
    Categoria_ID INT NOT NULL,
    FOREIGN KEY (Categoria_ID) REFERENCES Categoria(ID)
);

-- Criar tabela Estoque
CREATE TABLE Estoque
(
    Produto_ID INT PRIMARY KEY NOT NULL,
    Quantidade INT NOT NULL,
    FOREIGN KEY (Produto_ID) REFERENCES Produto(ID)
);

-- Consulta para produtos, categorias e estoque
SELECT p.Nome AS Nome_Produto, 
       c.Nome AS Nome_Categoria, 
       e.Quantidade
FROM Produto p
JOIN Categoria c ON p.Categoria_ID = c.ID
JOIN Estoque e ON p.ID = e.Produto_ID;

-- Excluir todos os produtos da categoria Roupas
DELETE p
FROM Produto p
JOIN Categoria c ON p.Categoria_ID = c.ID
WHERE c.Nome = 'Roupas';

-- Criar tabela Clientes
CREATE TABLE Clientes
(
    ID_Cliente INT PRIMARY KEY IDENTITY(1,1),
    Titulo VARCHAR(10) NULL,
    Primeiro_Nome VARCHAR(50) NOT NULL,
    Meio_Inicial VARCHAR(5) NULL,
    Ultimo_Nome VARCHAR(50) NOT NULL
);

-- Inserir dados em Clientes
INSERT INTO Clientes (Titulo, Primeiro_Nome, Meio_Inicial, Ultimo_Nome)
VALUES
('Sr.', 'Pedro', 'A', 'Silva'),
('Sra.', 'Ana', NULL, 'Costa'),
(NULL, 'João', 'B', 'Souza');

-- Recuperar lista única de nomes completos
SELECT DISTINCT
    CASE WHEN c.Titulo IS NULL THEN '' ELSE c.Titulo + ' ' END +
    CASE WHEN c.Primeiro_Nome IS NULL THEN '' ELSE c.Primeiro_Nome + ' ' END +
    CASE WHEN c.Meio_Inicial IS NULL THEN '' ELSE c.Meio_Inicial + ' ' END +
    CASE WHEN c.Ultimo_Nome IS NULL THEN '' ELSE c.Ultimo_Nome END AS NomeCompleto
FROM Clientes c;
