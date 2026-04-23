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
    (1,  'Notebook Dell Inspiron',   3500.00, '2024-01-15', 'https://exemplo.com/imagens/notebook-dell.jpg',     5),
    (2,  'Mouse Logitech MX Master',  350.00, '2024-02-20', 'https://exemplo.com/imagens/mouse-logitech.jpg',   15),
    (3,  'Teclado Mecânico Redragon', 280.00, '2024-03-10', 'https://exemplo.com/imagens/teclado-redragon.jpg',  8),
    (4,  'Monitor Samsung 27"',      1200.00, '2024-01-25', 'https://exemplo.com/imagens/monitor-samsung.jpg',   3),
    (5,  'Webcam Logitech C920',      450.00, '2024-04-05', 'https://exemplo.com/imagens/webcam-c920.jpg',      12),
    (6,  'Headset HyperX Cloud',      320.00, '2024-02-14', 'https://exemplo.com/imagens/headset-hyperx.jpg',    7),
    (7,  'SSD Kingston 1TB',          580.00, '2024-03-22', 'https://exemplo.com/imagens/ssd-kingston.jpg',     20),
    (8,  'Placa de Vídeo RTX 3060',  2800.00, '2024-01-30', 'https://exemplo.com/imagens/rtx3060.jpg',           2),
    (9,  'Memória RAM 16GB DDR4',     380.00, '2024-04-12', 'https://exemplo.com/imagens/ram-16gb.jpg',         25),
    (10, 'Cadeira Gamer DT3',        1500.00, '2024-02-28', 'https://exemplo.com/imagens/cadeira-dt3.jpg',       4);
    
SELECT * FROM Produtos;