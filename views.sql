-- =====================================
-- View - Livros disponíveis
-- =====================================

CREATE VIEW Livros_Disponiveis AS
SELECT 
    l.id_livro,
    l.titulo,
    l.autor
FROM Livros l
WHERE l.id_livro NOT IN (
    SELECT id_livro
    FROM Emprestimos
    WHERE data_devolucao IS NULL
);
