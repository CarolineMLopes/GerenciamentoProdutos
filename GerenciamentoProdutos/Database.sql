-- Script de criação do banco de dados para Sistema de Gerenciamento de Produtos
-- MySQL 8.0+

-- Criar o banco de dados
CREATE DATABASE IF NOT EXISTS gerenciamento_produtos;
USE gerenciamento_produtos;

-- Criar a tabela de produtos
CREATE TABLE IF NOT EXISTS produtos (
    idProdutos INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(200) NOT NULL,
    CustoUnitario DECIMAL(10,2) NOT NULL,
    DataCompra DATE NOT NULL,
    Imagem VARCHAR(500),
    Quantidade INT NOT NULL DEFAULT 0,
    DataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    DataAtualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Inserir dados de exemplo
INSERT INTO produtos (Nome, CustoUnitario, DataCompra, Imagem, Quantidade) VALUES
('Notebook Dell Inspiron', 3500.00, '2024-01-15', 'https://i.dell.com/is/image/DellContent/content/dam/ss2/product-images/dell-client-products/notebooks/inspiron-notebooks/16-5630/media-gallery/notebook-inspiron-16-5630-nt-blue-gallery-4.psd?fmt=png-alpha&pscan=auto&scl=1&hei=402&wid=536&qlt=100,1&resMode=sharp2&size=536,402&chrss=full', 10),
('Mouse Logitech MX Master', 450.00, '2024-01-20', 'https://resource.logitech.com/w_800,c_lpad,ar_1:1,q_auto,f_auto,dpr_1.0/d_transparent.gif/content/dam/logitech/en/products/mice/mx-master-3s/gallery/mx-master-3s-mouse-top-view-graphite.png', 25),
('Teclado Mecânico Razer', 650.00, '2024-02-10', 'https://assets3.razerzone.com/xLdJMQIbYDEJMwgCBHdzPkVHjXI=/1500x1000/https%3A%2F%2Fhybrismediaprod.blob.core.windows.net%2Fsys-master-phoenix-images-container%2Fhd9%2Fhf3%2F9081162055710%2Fblackwidow-v3-tenkeyless-1500x1000-1.png', 15),
('Monitor LG UltraWide 29"', 1800.00, '2024-02-15', 'https://www.lg.com/br/images/monitores/md07501532/gallery/D-1.jpg', 8),
('Webcam Logitech C920', 550.00, '2024-03-01', 'https://resource.logitech.com/w_800,c_lpad,ar_1:1,q_auto,f_auto,dpr_1.0/d_transparent.gif/content/dam/logitech/en/products/webcams/c920/gallery/c920-gallery-1.png', 20);

-- Consultas úteis

-- Ver todos os produtos
SELECT * FROM produtos ORDER BY Nome;

-- Ver produtos com estoque baixo (menos de 10 unidades)
SELECT * FROM produtos WHERE Quantidade < 10;

-- Calcular valor total do estoque
SELECT 
    SUM(CustoUnitario * Quantidade) as ValorTotalEstoque,
    COUNT(*) as TotalProdutos,
    SUM(Quantidade) as TotalUnidades
FROM produtos;

-- Produtos cadastrados por mês
SELECT 
    DATE_FORMAT(DataCompra, '%Y-%m') as MesCompra,
    COUNT(*) as TotalProdutos,
    SUM(CustoUnitario * Quantidade) as ValorTotal
FROM produtos
GROUP BY MesCompra
ORDER BY MesCompra DESC;

-- Criar índices para melhor performance
CREATE INDEX idx_nome ON produtos(Nome);
CREATE INDEX idx_datacompra ON produtos(DataCompra);
