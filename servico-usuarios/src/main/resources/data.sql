-- Inserir usuários base
INSERT INTO usuarios (id, nome, email, tipo) VALUES (1, 'João Silva', 'joao.silva@email.com', 'ALUNO');
INSERT INTO usuarios (id, nome, email, tipo) VALUES (2, 'Maria Santos', 'maria.santos@email.com', 'ALUNO');
INSERT INTO usuarios (id, nome, email, tipo) VALUES (3, 'Pedro Oliveira', 'pedro.oliveira@email.com', 'ALUNO');
INSERT INTO usuarios (id, nome, email, tipo) VALUES (4, 'Ana Costa', 'ana.costa@email.com', 'ALUNO');
INSERT INTO usuarios (id, nome, email, tipo) VALUES (5, 'Carlos Souza', 'carlos.souza@email.com', 'ALUNO');

INSERT INTO usuarios (id, nome, email, tipo) VALUES (6, 'Prof. Roberto Lima', 'roberto.lima@email.com', 'PROFESSOR');
INSERT INTO usuarios (id, nome, email, tipo) VALUES (7, 'Profa. Fernanda Alves', 'fernanda.alves@email.com', 'PROFESSOR');
INSERT INTO usuarios (id, nome, email, tipo) VALUES (8, 'Prof. Ricardo Mendes', 'ricardo.mendes@email.com', 'PROFESSOR');

-- Inserir alunos
INSERT INTO alunos (usuario_id, matricula, curso) VALUES (1, '2023001', 'Ciência da Computação');
INSERT INTO alunos (usuario_id, matricula, curso) VALUES (2, '2023002', 'Engenharia de Software');
INSERT INTO alunos (usuario_id, matricula, curso) VALUES (3, '2023003', 'Ciência da Computação');
INSERT INTO alunos (usuario_id, matricula, curso) VALUES (4, '2023004', 'Sistemas de Informação');
INSERT INTO alunos (usuario_id, matricula, curso) VALUES (5, '2023005', 'Engenharia de Software');

-- Inserir professores
INSERT INTO professores (usuario_id, departamento, siape) VALUES (6, 'Computação', 'SIAPE001');
INSERT INTO professores (usuario_id, departamento, siape) VALUES (7, 'Matemática', 'SIAPE002');
INSERT INTO professores (usuario_id, departamento, siape) VALUES (8, 'Engenharia', 'SIAPE003');
