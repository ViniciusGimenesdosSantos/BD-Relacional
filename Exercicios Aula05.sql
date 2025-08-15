### 13-09-2024 ###
#================#

#Exer1 - Calcular o numero de alunos do sexo feminino
#em cada curso. Classificar a listagem em ordem 
#alfabetica.
Código       Curso       Nro_alunos
  id       descritivo       00
 
SELECT c.id_curso "Código", c.descritivo "Curso",
COUNT(a.id_curso) "Nro de alunos no curso"
FROM cursos c INNER JOIN alunos a
ON (c.id_curso=a.id_curso)
WHERE a.sexo = "F"
GROUP BY c.id_curso
HAVING COUNT(a.id_curso) >= 6 
ORDER BY c.descritivo
 
  
  
#Exer2 - Calcular o numero de disciplinas ministradas
#por cada professor. Classificar a listagem em ordem 
#albetica pelo nome do professor.
Código  Professor    Curso        Nro_disciplinas
  id      nome     descritivo           00
  
SELECT p.id_professor "Código", p.nome "Nome",
c.descritivo "Curso", 
COUNT(d.id_professor) "Nro_disciplinas"
FROM professores p INNER JOIN cursos c
ON (p.id_curso=c.id_curso) INNER JOIN
disciplinas d ON (d.id_professor=p.id_professor)
GROUP BY p.id_professor
HAVING nro_disciplinas >= 5
ORDER BY p.nome

  
  
#Exer3 - Calcular o numero de alunos matriculados 
#em cada disciplina.
#Classificar a listagem pelo id da disciplina.
Código  Disciplina    Curso       Nro_Alunos
  id    descritivo    descritivo       00 

SELECT d.id_disciplina "Código",
       d.descritivo "Disciplina",
       c.descritivo "Curso",
       COUNT(m.id_disciplina) "Nro_Alunos"
FROM disciplinas d INNER JOIN cursos c 
ON (d.id_curso=c.id_curso) INNER JOIN 
matriculas m ON (m.id_disciplina=d.id_disciplina)
GROUP BY d.id_disciplina
ORDER BY d.id_disciplina


#Exer4 - Calcular a mensalidade que cada aluno 
#paga pelas disciplinas cursadas.
#Classificar a listagem pelo nome do 
#aluno.
Código     Nome     Curso     Valor_Mensalidade
  id              descritivo      R$ 0.000,00
  
SELECT a.id_aluno "Código", a.nome,
       c.descritivo "Curso",
CONCAT("R$ ",FORMAT(SUM(d.valor),2,"de_DE")) "Valor_Mensalidade",
COUNT(m.id_aluno) "Nro de Disciplinas"
FROM alunos a INNER JOIN cursos c
ON (a.id_curso=c.id_curso) INNER JOIN
matriculas m ON (a.id_aluno=m.id_aluno)
INNER JOIN disciplinas d 
ON (d.id_disciplina=m.id_disciplina)
GROUP BY a.id_aluno
ORDER BY a.nome


#Exer5 - Calcular a média das notas das 
#disciplinas por curso.
#Classificar a listagem pela média em ordem 
#descrente.
Código       Curso     Média



