CREATE DATABASE PizzariaDB;
GO

USE PizzariaDB;
GO

CREATE TABLE Usuario (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    SenhaHash NVARCHAR(255) NOT NULL,
    Perfil NVARCHAR(30) NOT NULL
);

CREATE TABLE Produto (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nome NVARCHAR(120) NOT NULL,
    Descricao NVARCHAR(255) NULL,
    Preco DECIMAL(10,2) NOT NULL,
    Ativo BIT NOT NULL DEFAULT 1
);

CREATE TABLE Pedido (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId INT NOT NULL,
    DataPedido DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Status NVARCHAR(30) NOT NULL,
    Total DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_Pedido_Usuario FOREIGN KEY (UsuarioId) REFERENCES Usuario(Id)
);

CREATE TABLE ItemPedido (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    PedidoId INT NOT NULL,
    ProdutoId INT NOT NULL,
    Quantidade INT NOT NULL,
    PrecoUnitario DECIMAL(10,2) NOT NULL,
    Subtotal AS (Quantidade * PrecoUnitario) PERSISTED,
    CONSTRAINT FK_ItemPedido_Pedido FOREIGN KEY (PedidoId) REFERENCES Pedido(Id),
    CONSTRAINT FK_ItemPedido_Produto FOREIGN KEY (ProdutoId) REFERENCES Produto(Id)
);

INSERT INTO Usuario (Nome, Email, SenhaHash, Perfil)
VALUES ('Administrador', 'admin@pizzaria.com', '$2a$10$senhaexemplo', 'ADMIN');

INSERT INTO Produto (Nome, Descricao, Preco, Ativo)
VALUES
('Pizza Margherita', 'Molho, muçarela e manjericão', 39.90, 1),
('Pizza Calabresa', 'Calabresa fatiada e cebola', 44.90, 1),
('Refrigerante 2L', 'Bebida gelada', 12.00, 1);
