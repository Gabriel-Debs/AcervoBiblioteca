create database livro_bd;
use livro_bd;

create table Usuarios(
id_usuario INT primary key auto_increment,
nome VARCHAR(100) NOT NULL,
sobrenome VARCHAR(100) NOT NULL,
email VARCHAR(150) NOT NULL,
senha VARCHAR(255) NOT NULL
);

create table Livros(
id_livro INT primary key auto_increment,
titulo VARCHAR (100) NOT NULL,
autor VARCHAR (100) NOT NULL, 
descricao VARCHAR (500)
);

create table Estoque(
id_estoque INT primary key auto_increment,
id_livro INT,
qtd_atual_estoque INT NOT NULL,
FOREIGN KEY (id_livro) REFERENCES Livros(id_livro)
);

create table Log_movimentacao_estoque(
id_movimentacao INT primary key auto_increment,
data_movimentacao DATE NOT NULL,
tipo VARCHAR (100) NOT NULL,
quantidade INT NOT NULL,
id_livro INT,
id_usuario INT ,
FOREIGN KEY (id_livro) REFERENCES Livros(id_livro),
FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (1, "Poliana", "Bonetti", "poliana.bonetti@aluno.senai.br", "1234"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (2, "Cauã", "Munhoz", "caua.munhoz@aluno.senai.br", "C.M.M0057"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (3, "Isabella", "Pelegrin", "isabella.pelegrin@aluno.senai.br", "IsaP.2008"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (4, "Isabelli", "Menon", "isabelli.menon@aluno.senai.br", "I.M.2212"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (5, "Henry", "Menon", "henry.menon@aluno.senai.br", "H.M.2212"); 