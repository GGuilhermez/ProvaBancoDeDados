-- database: ./biblioteca.sqlite

-- 1) Usuario
CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT,
    email TEXT
);

-- 2) Usuario Perfil (1:1)
CREATE TABLE usuarios_perfil (
    usuario_id INTEGER PRIMARY KEY,
    cpf TEXT,
    data_nascimento DATE,
    FOREIGN KEY(usuario_id) REFERENCES usuarios(id)
);

-- 3) Endereco (1:N)
CREATE TABLE enderecos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    cidade TEXT,
    estado TEXT,
    FOREIGN KEY(usuario_id) REFERENCES usuarios(id)
);

-- 4) Categoria (1:N)
CREATE TABLE categorias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT
);

-- 5) Editora (1:N)
CREATE TABLE editoras (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT
);

-- 6) Livro (1:N com categoria e editora)
CREATE TABLE livros (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo TEXT,
    autor TEXT,
    categoria_id INTEGER,
    editora_id INTEGER,
    FOREIGN KEY(categoria_id) REFERENCES categorias(id),
    FOREIGN KEY(editora_id) REFERENCES editoras(id)
);

-- 7) Livro Detalhes (1:1)
CREATE TABLE livros_detalhes (
    livro_id INTEGER PRIMARY KEY,
    isbn TEXT,
    paginas INTEGER,
    FOREIGN KEY(livro_id) REFERENCES livros(id)
);

-- 8) Exemplares (1:N com livros)
CREATE TABLE exemplares (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    livro_id INTEGER,
    codigo TEXT,
    FOREIGN KEY(livro_id) REFERENCES livros(id)
);

-- 9) Funcionarios
CREATE TABLE funcionarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT
);

-- 10) Emprestimos (1:N com usuarios e funcionarios)
CREATE TABLE emprestimos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    funcionario_id INTEGER,
    data_emprestimo DATE,
    data_devolucao_prevista DATE,
    data_devolucao DATE,
    FOREIGN KEY(usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY(funcionario_id) REFERENCES funcionarios(id)
);

-- 11) Itens Emprestimo (N:N → emprestimo <-> exemplar)
CREATE TABLE itens_emprestimo (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    emprestimo_id INTEGER,
    exemplar_id INTEGER,
    FOREIGN KEY(emprestimo_id) REFERENCES emprestimos(id),
    FOREIGN KEY(exemplar_id) REFERENCES exemplares(id)
);

-- 12) Multas (1:N com emprestimos)
CREATE TABLE multas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    emprestimo_id INTEGER,
    valor REAL,
    dias_atraso INTEGER,
    pago BOOLEAN,
    FOREIGN KEY(emprestimo_id) REFERENCES emprestimos(id)
);

-- 13) Reservas (1:N com usuarios e livros)
CREATE TABLE reservas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    livro_id INTEGER,
    data_reserva DATE,
    FOREIGN KEY(usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY(livro_id) REFERENCES livros(id)
);

-- 14) Cargos (1:N com funcionarios)
CREATE TABLE cargos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo TEXT
);

-- Categorias
INSERT INTO categorias (nome) VALUES
('Romance'),('Drama'),('Ficção'),('Fantasia'),
('Terror'),('História'),('Tecnologia'),('Infantil');

-- Editoras
INSERT INTO editoras (nome) VALUES
('Editora A'),('Editora B'),('Editora C'),('Editora D'),('Editora E'),
('Editora F'),('Editora G'),('Editora H'),('Editora I'),('Editora J');

-- Funcionários
INSERT INTO funcionarios (nome) VALUES
('Mariana'),('Roberto'),('Ana Paula'),('Lucas Almeida'),('João Silva');

-- Cargos
INSERT INTO cargos (titulo) VALUES
('Atendente'),('Bibliotecário'),('Gerente');

-- Usuários
INSERT INTO usuarios (nome, email) VALUES
('Usuario 1','user1@mail.com'),
('Usuario 2','user2@mail.com'),
('Usuario 3','user3@mail.com'),
('Usuario 4','user4@mail.com'),
('Usuario 5','user5@mail.com');

-- Usuário Perfil
INSERT INTO usuarios_perfil (usuario_id, cpf, data_nascimento) VALUES
(1,'111.111.111-11','1990-01-01'),
(2,'222.222.222-22','1991-02-02'),
(3,'333.333.333-33','1992-03-03'),
(4,'444.444.444-44','1993-04-04'),
(5,'555.555.555-55','1994-05-05');

-- Endereços
INSERT INTO enderecos (usuario_id, cidade, estado) VALUES
(1,'Cidade A','SP'),
(2,'Cidade B','RJ'),
(3,'Cidade C','MG'),
(4,'Cidade D','PE'),
(5,'Cidade E','BA');

-- Livros
INSERT INTO livros (titulo, autor, categoria_id, editora_id) VALUES
('Livro 1','Autor A',1,1),
('Livro 2','Autor B',2,2),
('Livro 3','Autor C',3,3),
('Livro 4','Autor D',4,4),
('Livro 5','Autor E',5,5);

-- Livros detalhes
INSERT INTO livros_detalhes (livro_id, isbn, paginas) VALUES
(1,'ISBN001',200),
(2,'ISBN002',150),
(3,'ISBN003',300),
(4,'ISBN004',250),
(5,'ISBN005',180);

-- Exemplares
INSERT INTO exemplares (livro_id, codigo) VALUES
(1,'EX001'),
(2,'EX002'),
(3,'EX003'),
(4,'EX004'),
(5,'EX005');

-- Empréstimos
INSERT INTO emprestimos (usuario_id, funcionario_id, data_emprestimo, data_devolucao_prevista) VALUES
(1,1,'2024-01-10','2024-01-20'),
(2,2,'2024-02-05','2024-02-15'),
(3,3,'2024-03-12','2024-03-22'),
(4,4,'2024-04-08','2024-04-18'),
(5,5,'2024-05-15','2024-05-25');

-- Itens de empréstimo
INSERT INTO itens_emprestimo (emprestimo_id, exemplar_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5);

-- Multas
INSERT INTO multas (emprestimo_id, valor, dias_atraso, pago) VALUES
(1,10.0,2,0),
(2,5.0,1,1),
(3,0.0,0,1);

-- Reservas
INSERT INTO reservas (usuario_id, livro_id, data_reserva) VALUES
(1,2,'2024-02-01'),
(2,3,'2024-03-01'),
(3,1,'2024-04-01');

PRAGMA foreign_keys = OFF;

PRAGMA foreign_keys = ON;

UPDATE usuarios
SET nome = 'VITORIA'
WHERE id = 1;

DROP TABLE livros;

ALTER TABLE funcionarios ADD COLUMN cargo_id INTEGER;

UPDATE funcionarios SET cargo_id = 1 WHERE nome = 'Mariana';
UPDATE funcionarios SET cargo_id = 2 WHERE nome = 'Roberto';
UPDATE funcionarios SET cargo_id = 2 WHERE nome = 'Ana Paula';
UPDATE funcionarios SET cargo_id = 2 WHERE nome = 'Lucas Almeida';
UPDATE funcionarios SET cargo_id = 1 WHERE nome = 'João Silva';