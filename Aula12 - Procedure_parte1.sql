*/==================================================
Criação de PROCEDURE (STORED Procedures) - Parte 1
===================================================*/
#Programas armazenados no servidor.
#Pré-compilados.
#Chamados de forma explícita para executar 
#alguma lógica de manipulação de dados.
#Podendo retornar ou não algum valor.

#Sintaxe#

DELIMITER //
DROP PROCEDURE IF EXISTS nome //
CREATE PROCEDURE nome (param IN, param OUT)
BEGIN
   *** corpo da PROCEDURE ***;
   ... querys.. ;
   SELECT * FROM funcionarios;
END
//
DELIMITER ;

#Executar uma procedure

CALL nome(parametros);

#Apagar uma procedure
DROP PROCEDURE IF EXISTS nome;
 

/*Exemplo1:

Criar uma procedure para listar todas as 
informações dos clientes da empresa de acordo 
com o critério abaixo:

1.(NULL)....Todos os clientes.
2.(Codigo)..Somente o cliente especificado pelo 
usuario. */

DELIMITER //
DROP PROCEDURE IF EXISTS proc_tabela_clientes //
CREATE PROCEDURE  proc_tabela_clientes (IN cod INT)
BEGIN
  IF (cod IS NULL) THEN
     SELECT * FROM clientes;
  ELSE
   IF (cod IN (SELECT id_cliente FROM clientes)) THEN
     SELECT * FROM clientes WHERE id_cliente = cod;
   ELSE
     SELECT CONCAT("Cliente ",cod," não cadastrado!!")  AS MSG;
   END IF;   
  END IF;     
END 
//
DELIMITER ;

#aplicação
CALL proc_tabela_clientes(NULL);


/*Exemplo1.2:

Criar uma procedure para listar todas as 
informações dos clientes da empresa de acordo 
com o critério abaixo:
1.(NULL)   Todos os clientes.
2.(Codigo) Somente o cliente especificado pelo 
usuario. 
obs: verificar se o cliente esta cadastrado
*/
DELIMITER //
DROP PROCEDURE IF EXISTS proc_ex1_clientes //
CREATE PROCEDURE proc_ex1_clientes (IN cod INT)
BEGIN
IF cod (IS NULL) THEN
SELECT * FROM clientes
ELSE
IF cod () THEN 
END
//
DELIMITER;




/*Exemplo 2: 
Criar uma query para montar uma tabela 
de preços de produtos:
opção1:com custo (1)
Codigo - Descritivo -Custo -Venda

opção2:sem custo (2)
Codigo - Descritivo - Venda
*/

### Lista de exercicios ###
#=========================#

/*1) Criar uma procedure que liste todos os 
dependentes de um determinado funcionarios
informado pelo usuario.
Obs:A procedure deverá verificar : 
a)Se o funcionario não esta cadastrado.
b)Se o funcionario não tem dependentes*/

Codigo  Nomefuncionario  Nomedependente	
DELIMITER //
DROP PROCEDURE IF EXISTS proc_listafilhos //
CREATE PROCEDURE proc_listafilhos (IN codf INT)
BEGIN
IF (codf IN (SELECT if_funcionario FROM funcionarios)) THEN
IF (codf IN (SELECT id_funcionario FROM dependentes)) THEN
SELECT f.id_funcionario "codigo", f.nome "nomefuncionario", d.nome "nomefilho"
FROM funcionarios f INNER JOIN dependentes d
ON (f.id_funcionario=d.id_funcionario)
WHERE f.id_funcionario = codf;
ELSE
SELECT CONCAT("O funcionario", codf, " não possui filhos") AS msg;

END IF;
ELSE
SELECT CONCAT("O funcionario", codf, " não foi encontrado") AS msg;

END IF;

END //
DELIMITER;

CALL proc_listafilhos(1); #tem filhos
CALL proc_listafilhos(9); #não tem filhos
CALL proc_listafilhos(90); #não cadastrado

/*2)Criar uma procedure que liste o total vendido por 
um determinado vendedor.Entrada: Codigo do vendedor
Obs:A procedure deverá verificar : 
a)Se o vendedor esta cadastrado.
b)Se o vendedor não realizou vendas deve vir com total zero*/

Codigo    	Nome    	TotalVendido 

DELIMITER //
DROP PROCEDURE IF EXISTS proc_vendedor //
CREATE PROCEDURE proc_vendedor ()
BEGIN
IF (codv IN (SELECT id_vendedor FROM vendedores)) THEN
SELECT v.id_vendedor "codigo", v.nome "nome",
FROM vendedores v LEFT JOIN nf_vendas nf
ON (v.id_vendedor=nf.id_vendedor)
WHERE v.id_vendedor = codv;
ELSE
SELECT CONCAT("vendedor ", codv, "não encontrado") AS msg;
END //
DELIMITER ;

CALL proc_vendedor(1); #tem vendas
CALL proc_vendedor(6); #não tem vendas
CALL proc_vendedor(10); #
/*3)Criar uma procedure que liste o total 
vendido de um determinado produto em um periodo 
determinado pelo usuario.
Entrada: Codigo do produto
	 Data inicial
	 Data Final
	 
Codigo   Descritivo    Total     Datai    Dataf	*/

DELIMITER //
DROP PROCEDURE IF EXISTS proc_total //
CREATE PROCEDURE proc_total (IN codp INT, datai DATE, dataf DATE)
BEGIN
IF (codp IN (SELECT id_produto FROM produtos)) THEN
IF (codp IN (SELECT id_produto FROM itens_nfv iv INNER JOIN nf_vendas nf ON (nf.id_nfv=iv.id_nfv) WHERE nf.emissao BETWEEN datai AND dataf)) THEN
SELECT p.id_produto "codigo", p.descritivo, 
SUM(iv.quantidade*iv.venda) "total", datai "data inicio", dataf "data final"
FROM produtos p INNER JOIN itens_nfv iv INNER JOIN nf_vendas nf ON (nf.id_nfv=iv.id_nfv) 
WHERE p.id_produto = codp AND nf.emissao BETWEEN datai AND dataf;
ELSE
SELECT CONCAT("produto ", codp, "não possui vendas no periodo") AS msg;
END IF;
ELSE
SELECT CONCAT("produto ", codp, "não cadaastrado") AS msg;
END IF;
END //
DELIMITER ;

CALL proc_total(1, "2024-02-12","2024-10-01")
CALL proc_total(2, "2023-02-12","202