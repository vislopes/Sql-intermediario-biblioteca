-- =====================================
-- Consultas SQL Intermediárias
-- =====================================

-- 1. Livros emprestados no momento
SELECT 
    l.titulo,
    u.nome AS usuario,
    e.data_emprestimo
FROM Emprestimos e
INNER JOIN Livros l ON l.id_livro = e.id_livro
INNER JOIN Usuarios u ON u.id_usuario = e.id_usuario
WHERE e.data_devolucao IS NULL;

-- 2. Quantidade de empréstimos por usuário
SELECT 
    u.nome,
    COUNT(e.id_emprestimo) AS total_emprestimos
FROM Usuarios u
LEFT JOIN Emprestimos e ON e.id_usuario = u.id_usuario
GROUP BY u.nome;

-- 3. Usuários que nunca pegaram livros emprestados
SELECT nome
FROM Usuarios
WHERE id_usuario NOT IN (
    SELECT id_usuario
    FROM Emprestimos
);

-- 4. Livros mais emprestados
SELECT 
    l.titulo,
    COUNT(e.id_emprestimo) AS total_emprestimos
FROM Livros l
INNER JOIN Emprestimos e ON e.id_livro = l.id_livro
GROUP BY l.titulo
ORDER BY total_emprestimos DESC;
