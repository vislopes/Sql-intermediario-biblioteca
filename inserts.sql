-- =====================================
-- Inserts - Sistema de Biblioteca
-- =====================================

INSERT INTO Usuarios (nome, email) VALUES
('Ana Souza', 'ana.souza@email.com'),
('Carlos Lima', 'carlos.lima@email.com'),
('Marina Costa', 'marina.costa@email.com'),
('João Pereira', 'joao.pereira@email.com');

INSERT INTO Livros (titulo, autor, ano_publicacao) VALUES
('Dom Casmurro', 'Machado de Assis', 1899),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943),
('1984', 'George Orwell', 1949),
('A Revolução dos Bichos', 'George Orwell', 1945);

INSERT INTO Emprestimos (id_usuario, id_livro, data_devolucao) VALUES
(1, 1, NULL),
(1, 2, '2026-01-15'),
(2, 3, NULL),
(3, 4, '2026-01-10');
