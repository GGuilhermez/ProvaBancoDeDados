-- database: ./biblioteca.sqlite

-- Consulta 1 – Listar todos os livros com suas categorias
SELECT l.id, l.titulo, c.nome AS categoria
FROM livros l
JOIN categorias c ON c.id = l.categoria_id;

-- Consulta 2 – Listar usuários e seus endereços
SELECT u.nome, e.cidade, e.estado
FROM usuarios u
JOIN enderecos e ON e.usuario_id = u.id;

-- Consulta 3 – Listar todos os empréstimos feitos em 2024
SELECT id, usuario_id, data_emprestimo
FROM emprestimos
WHERE data_emprestimo BETWEEN '2024-01-01' AND '2024-12-31';

-- Consulta 4 – Listar livros reservados por um usuário específico
SELECT r.id AS reserva, u.nome, l.titulo
FROM reservas r
JOIN usuarios u ON u.id = r.usuario_id
JOIN livros l ON l.id = r.livro_id;

-- Consulta 5 – Listar exemplares e seus livros
SELECT ex.id, ex.codigo, l.titulo
FROM exemplares ex
JOIN livros l ON l.id = ex.livro_id;

-- Consulta 6 – Listar multas com nome do usuário e valor
SELECT m.id, u.nome, m.valor, m.dias_atraso, m.pago
FROM multas m
JOIN emprestimos e ON e.id = m.emprestimo_id
JOIN usuarios u ON u.id = e.usuario_id;

-- Consulta 7 – Listar livros e suas editoras
SELECT l.titulo, e.nome AS editora
FROM livros l
JOIN editoras e ON e.id = l.editora_id;

-- Consulta 8 – Listar funcionários e seus cargos
SELECT f.nome, c.titulo AS cargo
FROM funcionarios f
JOIN cargos c ON c.id = f.cargo_id;

-- Consulta 9 – Listar livros mais emprestados (quantidade)
SELECT l.titulo, COUNT(*) AS total_vezes
FROM itens_emprestimo ie
JOIN exemplares ex ON ex.id = ie.exemplar_id
JOIN livros l ON l.id = ex.livro_id
GROUP BY l.titulo
ORDER BY total_vezes DESC;

-- Consulta 10 – Listar empréstimos com usuário, funcionário e exemplar
SELECT e.id AS emprestimo_id, u.nome AS usuario, f.nome AS funcionario, ex.codigo AS exemplar
FROM emprestimos e
JOIN usuarios u ON u.id = e.usuario_id
JOIN funcionarios f ON f.id = e.funcionario_id
JOIN itens_emprestimo ie ON ie.emprestimo_id = e.id
JOIN exemplares ex ON ex.id = ie.exemplar_id;

-- Consulta 11 – Listar livros emprestados com categoria, editora, usuário e funcionário
SELECT l.titulo, c.nome AS categoria, ed.nome AS editora,
       u.nome AS usuario, f.nome AS funcionario
FROM itens_emprestimo ie
JOIN exemplares ex ON ex.id = ie.exemplar_id
JOIN livros l ON l.id = ex.livro_id
JOIN categorias c ON c.id = l.categoria_id
JOIN editoras ed ON ed.id = l.editora_id
JOIN emprestimos em ON em.id = ie.emprestimo_id
JOIN usuarios u ON u.id = em.usuario_id
JOIN funcionarios f ON f.id = em.funcionario_id;

-- Consulta 12 – Histórico completo de um usuário (reservas, empréstimos, exemplares, livros)
SELECT u.nome AS usuario, l.titulo, ex.codigo AS exemplar,
       em.data_emprestimo, r.data_reserva
FROM usuarios u
LEFT JOIN reservas r ON r.usuario_id = u.id
LEFT JOIN livros l ON l.id = r.livro_id
LEFT JOIN exemplares ex ON ex.livro_id = l.id
LEFT JOIN itens_emprestimo ie ON ie.exemplar_id = ex.id
LEFT JOIN emprestimos em ON em.id = ie.emprestimo_id
WHERE u.id = 1;

-- Consulta 13 – Quantidade de empréstimos por funcionário
SELECT f.nome, COUNT(e.id) AS total_emprestimos
FROM funcionarios f
LEFT JOIN emprestimos e ON e.funcionario_id = f.id
GROUP BY f.nome
ORDER BY total_emprestimos DESC;

-- Consulta 14 – Listar livros que nunca foram emprestados
SELECT l.id, l.titulo
FROM livros l
LEFT JOIN exemplares ex ON ex.livro_id = l.id
LEFT JOIN itens_emprestimo ie ON ie.exemplar_id = ex.id
WHERE ie.id IS NULL;