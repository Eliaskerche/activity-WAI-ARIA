CREATE DATABASE IF NOT EXISTS petshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE petshop;
CREATE TABLE IF NOT EXISTS administradores(
 idadmin INT AUTO_INCREMENT PRIMARY KEY,nome VARCHAR(100) NOT NULL,email VARCHAR(150) NOT NULL UNIQUE,senha VARCHAR(255) NOT NULL,criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS categorias(
 idcategoria INT AUTO_INCREMENT PRIMARY KEY,nome VARCHAR(80) NOT NULL UNIQUE,criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS produtos(
 idproduto INT AUTO_INCREMENT PRIMARY KEY,nome VARCHAR(150) NOT NULL,descricao TEXT NULL,preco DECIMAL(10,2) NOT NULL,estoque INT NOT NULL DEFAULT 0,estoque_minimo INT NOT NULL DEFAULT 3,categoria_id INT NULL,imagem VARCHAR(255) NULL,destaque TINYINT(1) NOT NULL DEFAULT 0,ativo TINYINT(1) NOT NULL DEFAULT 1,criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 FOREIGN KEY(categoria_id) REFERENCES categorias(idcategoria) ON DELETE SET NULL
);
CREATE TABLE IF NOT EXISTS pedidos(
 idpedido INT AUTO_INCREMENT PRIMARY KEY,cliente_nome VARCHAR(150) NOT NULL,email VARCHAR(150) NOT NULL,telefone VARCHAR(30) NOT NULL,cep VARCHAR(15) NOT NULL,endereco VARCHAR(180) NOT NULL,numero VARCHAR(20) NOT NULL,cidade VARCHAR(120) NOT NULL,observacoes TEXT NULL,total DECIMAL(10,2) NOT NULL,status ENUM('recebido','em_separacao','enviado','concluido','cancelado') DEFAULT 'recebido',criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS pedido_itens(
 iditem INT AUTO_INCREMENT PRIMARY KEY,pedido_id INT NOT NULL,produto_id INT NULL,nome_produto VARCHAR(150) NOT NULL,preco DECIMAL(10,2) NOT NULL,quantidade INT NOT NULL,
 FOREIGN KEY(pedido_id) REFERENCES pedidos(idpedido) ON DELETE CASCADE,
 FOREIGN KEY(produto_id) REFERENCES produtos(idproduto) ON DELETE SET NULL
);
INSERT IGNORE INTO categorias(nome) VALUES ('Cães'),('Gatos'),('Rações'),('Brinquedos'),('Higiene e cuidados'),('Acessórios');
-- Gere o hash com password_hash('123456', PASSWORD_DEFAULT) e substitua o valor abaixo antes do primeiro acesso.
-- Hash abaixo corresponde à senha inicial 123456.
INSERT IGNORE INTO administradores(nome,email,senha) VALUES
('Administrador','admin@pataecia.com','$2y$12$tXOCtukqzW1lvUXSi/4Yt.O2KkeddFtEajUXDqmzhhe.4Dz.XYeP.');
INSERT INTO produtos(nome,descricao,preco,estoque,estoque_minimo,categoria_id,destaque) VALUES
('Ração Premium para Cães 1kg','Nutrição completa para o dia a dia do seu melhor amigo.',39.90,24,5,3,1),
('Brinquedo Mordedor','Diversão e enriquecimento para os momentos de brincadeira.',24.90,18,4,4,1),
('Areia Higiênica para Gatos','Praticidade e cuidado para a rotina do seu gatinho.',29.90,15,4,2,0),
('Coleira Confortável','Acessório leve para passeios mais tranquilos.',34.90,12,3,6,0);
