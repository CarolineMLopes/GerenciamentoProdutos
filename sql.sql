CREATE DATABASE BDprodutos;
USE BDprodutos;

CREATE TABLE Produtos (
    idProduto     INT PRIMARY KEY,
    Nome          VARCHAR(100)  NOT NULL,
    CustoUnitario DECIMAL(10,2) NOT NULL,
    DataCompra    DATE          NOT NULL,
    ImagemURL     VARCHAR(255)  NULL,
    Quantidade    INT           NOT NULL
);

INSERT INTO Produtos (idProduto, Nome, CustoUnitario, DataCompra, ImagemURL, Quantidade)
VALUES 
    (1,  'Notebook Dell Inspiron',   3500.00, '2024-01-15', 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?q=80&w=500',     5),
    (2,  'Mouse Logitech MX Master',  350.00, '2024-02-20', 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?q=80&w=500',   15),
    (3,  'Teclado Mecânico Redragon', 280.00, '2024-03-10', 'https://images.unsplash.com/photo-1511467687858-23d96c32e4ae?q=80&w=500',    8),
    (4,  'Monitor Samsung 27"',      1200.00, '2024-01-25', 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?q=80&w=500',    3),
    (5,  'Webcam Logitech C920',      450.00, '2024-04-05', 'https://images.unsplash.com/photo-1623949556303-b0d17d198863?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',    12),
    (6,  'Headset HyperX Cloud',      320.00, '2024-02-14', 'https://images.unsplash.com/photo-1546435770-a3e426bf472b?q=80&w=500',    7),
    (7,  'SSD Kingston 1TB',          580.00, '2024-03-22', 'https://images.unsplash.com/photo-1720048169387-84bbb8fd8ec9?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',    20),
    (8,  'Placa de Vídeo RTX 3060',  2800.00, '2024-01-30', 'https://images.unsplash.com/photo-1591488320449-011701bb6704?q=80&w=500',    2),
    (9,  'Memória RAM 16GB DDR4',     380.00, '2024-04-12', 'https://images.unsplash.com/photo-1562976540-1502c2145186?q=80&w=500',    25),
    (10, 'Cadeira Gamer DT3',        1500.00, '2024-02-28', 'https://images.unsplash.com/photo-1670946839270-cc4febd43b09?q=80&w=688&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',    4);
    
SELECT * FROM Produtos;
