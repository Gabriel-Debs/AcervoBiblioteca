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
qtd_atual_estoque INT NOT NULL DEFAULT 0,
CONSTRAINT fk_estoque_livro
FOREIGN KEY (id_livro) REFERENCES Livros(id_livro)
ON DELETE CASCADE
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

create table Log_movimentacao_estoque(
id_movimentacao INT primary key auto_increment,
data_movimentacao DATE NOT NULL,
tipo VARCHAR (100) NOT NULL,
quantidade INT NOT NULL,
id_livro INT,
id_usuario INT ,
CONSTRAINT fk_log_livro
FOREIGN KEY (id_livro) REFERENCES Livros(id_livro)
ON DELETE CASCADE,
FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
ON DELETE RESTRICT
);

-- usuarios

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

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (6, "Guilherme", "Calori", "guilherme.calori@aluno.senai.br", "123456"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (7, "Giovanna", "Sebastião", "giovanna.sebastiao@aluno.senai.br", "gidepaula"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (8, "Ana Gabrielly", "Pereira", "ana.g.santos28@aluno.senai.br", "gaby_santos"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (9, "Beatriz", "Borges", "beatriz.f.borges@aluno.senai.br", "Bea7898"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (10, "Eduardo", "Marques", "eduardo.marques9@aluno.senai.br", "C4du"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (11, "Pedro", "Silva", "pedro.p.silva46@aluno.senai.br", "pedroJATS"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (12, "Otávio", "Caliman", "otavio.caliman@aluno.senai.br", "otavio.t.caliman"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (13, "Vinícius", "Mourão", "vinicius.m.cruz9@aluno.senai.br", "vinicius.m.cruz"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (14, "Alexandre", "Alves", "alexandre.alves10@aluno.senai.br", "ale2209"); 

INSERT INTO Usuarios (id_usuario, nome, sobrenome, email, senha)
VALUES (15, "Victor", "Burian", "victor.octaviano@aluno.senai.br", "vitin45"); 


-- Livros

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (1, "Opúsculo Humanitário (1853)", "Nísia Floresta", "Reflexão crítica sobre a condição feminina no Brasil do século XIX.");

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (2, "Nebulosas(1872)", "Narcisa Amália", "Poemas que exploram introspecção, espiritualidade e natureza.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (3, "Memórias de Martha (1888)", "Julia Lopes de Almeida", "Narrativa sobre tensões sociais e afetivas do final do século XIX.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (4, "O Cristo Cigano", "Sophia de Mello Breyner Andresen", "Poema épico sobre amor, arte e sacrifício.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (5, "Balada de Amor ao Vento (1990)", "Paulina Chiziane", "Romance moçambicano que aborda o amor e a condição feminina.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (6, "Dom Quixote", "Miguel de Cervantes", "A história de um fidalgo que, enlouquecido pelos livros de cavalaria, resolve virar cavaleiro andante, vivendo aventuras ilusórias ao lado de seu fiel escudeiro Sancho Pança.");

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (7, "1984", "George Orwell", "Um romance distópico sobre um futuro vigiado pelo grande irmão, onde o governo totalitário controla pensamentos e ações, e o protagonista tenta resistir à opressão.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (8, "Orgulho e Preconceito", "Jane Austen", "Acompanha a astuta Elizabeth Bennet enquanto ela navega por questões de maneiras, educação, moralidade e casamento na sociedade aristocrática inglesa do início do século XIX.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (9, "A Metamorfose", "Franz Kafka", "Gregor Samsa acorda transformado em um inseto monstruoso e precisa lidar com a rejeição da família e sua nova condição existencial.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (10, "O Pequeno Príncipe", "Antoine de Saint-Exupéry", "Um piloto perdido no deserto encontra um jovem príncipe de outro planeta, explorando temas como amor, amizade e o sentido da vida com uma perspectiva poética e ingênua.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (11, "Frankenstein", "Mary Shelley", "Victor Frankenstein, um cientista, cria vida a partir de matéria morta, mas abandona sua criatura, gerando consequências trágicas.");

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (12, "Cem Anos de Solidão", "Gabriel García Márquez", "Narra a saga da família Buendía na cidade fictícia de Macondo, misturando realidade e fantasia (realismo mágico) ao longo de gerações.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (13, "Vidas Secas", "Graciliano Ramos", "Retrata a luta de Fabiano e sua família contra a miséria e a seca no sertão nordestino, destacando a animalização do homem pela fome.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (14, "A Hora da Estrela", "Clarice Lispector", "A história de Macabéa, uma datilógrafa alagoana pobre e invisível no Rio de Janeiro, narrada com profundidade psicológica sobre a existência e a pobreza.");  

INSERT INTO Livros (id_livro, titulo, autor, descricao)
VALUES (15, "A Revolução dos Bichos", "George Orwell", "Uma fábula satírica onde animais de uma fazenda derrubam seus donos humanos, mas acabam criando uma nova forma de tirania, espelhando a Revolução Russa.");  


-- Estoques

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (1, 1, 10);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (2, 2, 13);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (3, 3, 13);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (4, 4, 20);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (5, 5, 8);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (6, 6, 7);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (7, 7, 10);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (8, 8, 16);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (9, 9, 15);

INSERT INTO Estoque (id_estoque, id_livro, qtd_atual_estoque)
VALUES (10, 10, 8);

-- Log_movimentacao_estoque

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (1, '2025-10-25', "Saída",1, 1, 1);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (2, '2025-12-05', "Entrada", 6, 2, 2);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (3, '2025-10-05', "Saída", 8, 3, 3);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (4, '2025-11-13', "Entrada", 2, 4, 4);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (5, '2025-08-31', "Saída", 1, 5, 5);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (6, '2026-02-10', "Saída",1, 6, 6);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (7, '2026-02-04', "Entrada", 6, 7, 7);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (8, '2026-02-18', "Saída", 8, 8, 8);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (9, '2026-01-15', "Entrada", 2, 9, 9);

INSERT INTO Log_movimentacao_estoque(id_movimentacao, data_movimentacao, tipo, quantidade, id_livro, id_usuario)
VALUES (10, '2026-01-25', "Saída", 1, 10, 10);

-- Exercicio 3
-- 1
SELECT CONCAT(nome, ' ', sobrenome) AS nome_sobrenome, email FROM Usuarios
ORDER BY nome ASC;

-- 2
SELECT L.titulo, E.qtd_atual_estoque FROM Livros L
INNER JOIN Estoque E ON L.id_livro = E.id_livro
ORDER BY L.titulo ASC;

-- 3
SELECT 
    u.nome AS Usuarios,
    l.titulo AS Livro,
    log.quantidade,
    log.tipo AS movimentacao
FROM Log_movimentacao_estoque AS log
INNER JOIN Usuarios AS u ON log.id_usuario = u.id_usuario
INNER JOIN Livros AS l ON log.id_livro = l.id_livro;
    
-- 4
SELECT 
    l.titulo, 
    e.qtd_atual_estoque
FROM Livros l
INNER JOIN Estoque e ON l.id_livro = e.id_livro
WHERE e.qtd_atual_estoque < 5;
INSERT INTO Estoque (id_livro, qtd_atual_estoque) VALUES (11, 3);

-- Exercicio 4
-- 1 
UPDATE Usuarios
SET 
    nome = 'Ana',
    sobrenome = 'Silva Souza'
WHERE id_usuario = 8;

-- 2
UPDATE Estoque
SET qtd_atual_estoque = qtd_atual_estoque + 10
WHERE id_livro = 6;

-- 3
UPDATE Usuarios
SET senha = 123456
WHERE email = 'poliana.bonetti@aluno.senai.br';

-- 4
UPDATE Estoque
SET qtd_atual_estoque = 1
WHERE qtd_atual_estoque = 0;

-- Exercicio 5
-- 1
DELETE FROM Livros
WHERE id_livro = 10;

-- 2
DELETE FROM Livros
WHERE id_livro = 2;

-- 3 
DELETE FROM Usuarios
WHERE id_usuario = 1;

-- 4
DELETE FROM Log_movimentacao_estoque
WHERE tipo = 'Ajuste';