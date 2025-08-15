#Ex1 - calcular o numero de alunos do sexo feminino em cada curso. classificar a listagem em ordem alfabetica
CREATE OR REPLACE VIEW vw_listagem_curso AS
SELECT c.id_curso "Codigo", c.descritivo "Curso",
COUNT(a.id_curso) "N_alunos"
FROM cursos c INNER JOIN alunos a
ON (c.id_curso=a.id_curso)
WHERE sexo = "F" 
GROUP BY c.id_curso
HAVING N_alunos
ORDER BY c.descritivo

#Ex2 - calcular o numero de disciplinas ministradas por cada professor. classificar a listagem em ordem alfabetica pelo nome do professor.
CREATE OR REPLACE VIEW vw_professores_disciplinas AS
SELECT p.id_professor "codigo", p.nome "nome", c.descritivo "curso",
COUNT(d.id_professor) "N_disciplinas" 
FROM professores p INNER JOIN cursos c 
ON (p.id_curso=c.id_curso) INNER JOIN disciplinas d ON (d.id_professor=p.id_professor)
GROUP BY p.id_professor
ORDER BY p.nome

#Ex3 - calcular o numero de alunos matriculados em cada disciplina. classificar a listagem pelo id da disciplina
CREATE OR REPLACE VIEW vw_alunos_disciplinas AS
SELECT d.id_disciplina "codigo", d.descritivo "disciplina", c.descritivo "curso",
COUNT(m.id_disciplina) "N_alunos_matriculados"
FROM disciplinas d INNER JOIN cursos c
ON (d.id_curso=c.id_curso) INNER JOIN matriculas m ON (m.id_disciplina=d.id_disciplina)
GROUP BY d.id_disciplina
ORDER BY id.disciplina

#Ex4 - calcular a mensalidade que cada aluno paga pelas disciplinas cursadas. classificar a listagem pelo nome do aluno
CREATE OR REPLACE vw_mensalidade AS
SELECT a.id_aluno "codigo", a.nome "nome", c.descritivo "curso",
CONCAT("R$ ",FORMAT(SUM(d.valor),2,"de_DE")) "Valor_mensalidade",
COUNT(m.id_aluno) "N_disciplinas"
FROM alunos a INNER JOIN cursos c
ON (a.id_curso=c.id_curso) INNER JOIN matriculas m ON (a.id_aluno=m.id_aluno) INNER JOIN disciplinas d ON (d.id_disciplina=m.id_disciplina)
GROUP BY a.id_aluno
ORDER BY a.nome

SELECT * FROM vw_mensalidade
ORDER BY valor_mensalidade
