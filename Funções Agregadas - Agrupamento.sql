### Funções Agregadas - Agrupamento ###
SUM(param) - numerico - soma valores
AVG(param) - numerico - média aritmética
COUNT(param) - id - contador de resgistros
MAX(param) - maior elemento de um grupo 
MIN(param) - menor elemento de um grupo

#Ex1-Calcular quantos médicos a clinica
#tem cadastrados
DAY() - dia de um campo DATE
MONTH() - mês de um campo DATE
YEAR() - ano de um campo DATE
SELECT COUNT(*) "Nro de médicos cadastrados"
FROM medicos
#where sexo="F" and year(data_nasc)>1990
WHERE sexo="F" OR YEAR(data_nasc)>1990

SELECT COUNT(id_medico) "Nro de médicos cadastrados"
FROM medicos
WHERE sexo="F" AND YEAR(data_nasc)>1990
#WHERE sexo="F" OR YEAR(data_nasc)>1990

#Ex2- Contar quantos atendimentos foram 
#realizados na clinica.
SELECT COUNT(*) "Nro de atendimentos"
FROM atendimentos
WHERE data_a BETWEEN "2024-08-01" 
AND "2024-08-10" AND id_medico IN (3,4,5,10);

#Ex3 - Calcular a media das idades entre 
#todos os médicos.
CURRENT_DATE()
SELECT FORMAT(AVG(YEAR(CURRENT_DATE())-YEAR(DATA_NASC)),2) "Media das idades dos medicos"
FROM medicos

#Ex4 - Calcular a media dos valores de exames
#cadastrados.
SELECT CONCAT("R$ ",FORMAT(AVG(valor),2,"de_DE")) "Media dos valores de exames"
FROM exames 

SELECT SUM(valor),COUNT(valor),
       SUM(valor)/COUNT(valor)
FROM exames

#Ex5-Calcular a receita da clinica dos atendimentos
#considerando o valor da consulta padrão R$ 250,00.
SELECT 
CONCAT("R$ ",FORMAT(COUNT(a.id_atendimento) * 250.00,2, "de_DE")) 
                              "Receita da Clinica"
FROM atendimentos a INNER JOIN medicos m
ON (m.id_medico=a.id_medico)
WHERE m.sexo = "F"

#Ex6 - Achar o exame com o maior valor (caro)
SELECT MAX(valor) "Maior valor"
FROM exames
#Ex7 - Achar o exame com o menor valor (barato)
SELECT MIN(valor) "Menor valor"
FROM exames
#Ex8-Achar o exame com o maior e menor valor.
SELECT MAX(valor) "Maior valor",
       MIN(valor) "Menor valor"
FROM exames


#=================================#
## base de dados : faculdade_wds ##
#=================================#

#Exer1 - Contar o numero de alunos do sexo 
#masculino da faculdade. 
"Numero Total de alunos"
SELECT COUNT(id_aluno) "Numero Total de alunos"
FROM alunos 
WHERE sexo = "M"
#Exer2 - Calcular a receita da faculdade. A 
#receita da faculdade é a soma dos valores de
#todas as disciplinas que estão sendo cursadas.
"Receita da Faculdade"
SELECT 
CONCAT("R$ ",FORMAT(SUM(d.valor),2,"de_de")) "Receita da Faculdade"
FROM disciplinas d INNER JOIN matriculas m
ON (d.id_disciplina=m.id_disciplina)

#Exer3 - Calcular a receita de cada curso da
#da faculdade.

SELECT c.id_curso "Código",
       c.descritivo,
CONCAT("R$ ",FORMAT(SUM(d.valor),2,"de_DE"))
                            "Receita"
FROM disciplinas d INNER JOIN matriculas m
ON (d.id_disciplina=m.id_disciplina) 
INNER JOIN cursos c ON (c.id_curso=d.id_curso)
GROUP BY c.id_curso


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






###Conceito de VIEW #####
/*=======================*/
/*Criação de uma Visão (view)
 * tabela virtual(visão)
 * não existe "fisicamente"
 * não pode sofrear atualizações > salvo quando 
   é formada por uma unica tabela.*/
    
## Sintaxe

CREATE OR REPLACE VIEW nome da visão AS
    SELECT
    FROM 
    WHERE ...
