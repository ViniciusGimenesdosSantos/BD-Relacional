###====== Revisão para a prova ========###

#1.Listar todos os produtos com suas respectivas 
#categorias.Classificar a listagem pelo preço de
#do produto.
Codigo   Descritivo   Preço_Venda  Categoria
		      R$ 0.000,00  descritivo
SELECT p.id_produto "codigo", p.descritivo,
CONCAT("R$ ",FORMAT(p.venda,2,"de_DE")) "preço_venda",
c.descritivo "categoria"
FROM produtos p INNER JOIN categorias c
ON (p.id_categoria=c.id_categoria)
ORDER BY p.venda DESC

#2.Listar todos os produtos que ainda não tiveram
#nenhuma venda.
Código   Descritivo   Categoria

SELECT p.id_produto "codigo", p.descritivo,
c.descritivo "categoria"
FROM produtos p INNER JOIN categorias c
ON (p.id_categoria=c.id_categoria) LEFT JOIN
itens_nfv iv ON (p.id_produto=iv.id_produto)
WHERE iv.id_produto IS NULL

#3.Listar todos os produtos cujo estoque esteja 
#abaixo de 100 unidades e preço de venda entre 
#200.00 e 300.00.Classificar a listagem pelo 
#descritivo do produto.
Código  Descritivo  PreçoVenda   Estoque  Categoria
		    R$ 0.000,00           descritivo

/*3.1*/CREATE OR REPLACE VIEW vw_lista_produtos AS
SELECT p.id_produto "codigo", p.descritivo,
CONCAT("R$ ",FORMAT(p.venda,2,"de_DE")) "preço_venda",
p.estoque, c.descritivo "categoria"
FROM produtos p INNER JOIN categorias c
ON (p.id_categoria=c.id_categoria)
WHERE p.estoque < 100 AND p.venda BETWEEN 200 AND 300
ORDER BY p.descritivo

/*3.1*/SELECT * FROM vw_lista_produtos

#3.1 Tranformar a query do exercicio 2 em uma visão.
 
#4.Listar todas as notas fiscais de venda de acordo 
#com o layout abaixo.Classificar a listagem pela 
#data de emissaõ da NF.
 NroNF   Emissão     Valor        Vendedor  Cliente                 
       dd/mm/AAAA   R$ 0.000,00     nome     nome

/*4.1*/CREATE OR REPLACE VIEW vw_lista_nf AS
SELECT nf.id_nfv "NroNF",
DATE_FORMAT(nf.emissao,"%d/%m/%y") "emissao",
CONCAT("R$ ",FORMAT(nf.valor,2,"de_DE")) "valor",
v.nome "vendedor", c.nome "cliente"
FROM nf_vendas nf INNER JOIN vendedores v
ON (nf.id_vendedor=v.id_vendedor) INNER JOIN clientes c
ON (nf.id_cliente=c.id_cliente)
ORDER BY nf.emissao

/*4.1*/SELECT * FROM vw_lista_nf
       
#4.1 Tranformar a query do exercicio 3 em uma visão.
 
#5. Listar o total vendido por cada vendedor da
#loja Fatecvan.
Código    Nome     Total_Vendido
		   R$ 0.000,00
SELECT v.id_vendedor "codigo", v.nome "nome",
CONCAT("R$ ",FORMAT(SUM(nf.valor),2,"de_DE")) "total_vendido"
FROM nf_vendas nf INNER JOIN vendedores v
ON (nf.id_vendedor=v.id_vendedor)
GROUP BY v.id_vendedor

#5.1 Listar todos os produtos vendidos.Ordenar
#pelo descritivo do produto.
Código   Descritivo    Quantidade  Preço_Venda

SELECT p.id_produto "codigo", p.descritivo,
iv.quantidade, 
CONCAT("R$ ",FORMAT(iv.venda,2,"de_DE")) "preço_venda"
FROM produtos p INNER JOIN itens_nfv iv
ON (p.id_produto=iv.id_produto)
ORDER BY p.descritivo


#6.Criar uma lista0 com a quantidade total vendida 
#de cada produto. Filtrar somente os produtos que
#somaram mais do que 2 unidades vendidas.
Código   Descritivo   Quantidade_total

SELECT nf.id_produto "codigo", p.descritivo  "descritivo", SUM(nf.quantidade) "quantidade"
FROM itens_nfv nf INNER JOIN produtos p
ON (p.id_produto=nf.id_produto)
GROUP BY nf.id_produto
HAVING SUM(nf.quantidade) > 2

SELECT p.id_produto "codigo", p.descritivo,
SUM(iv.quantidade) "quantidade_total"
FROM produtos p INNER JOIN itens_nfv iv
ON (p.id_produto=iv.id_produto)
GROUP BY p.id_produto
HAVING SUM(iv.quantidade) > 2



#7.Calcular o valor a ser recebido por cada
#vendedor com relação ao total vendido.
#Valor_a_Receber = salario_fixo + (comissão/100*total vendido)
Código  Nome  Total_Vendido  Comissão  Valor_a_Receber

SELECT v.id_vendedor "codigo", v.nome,
SUM(nf.valor) "total_vendido",
CONCAT(v.comissao, "%") "comissao",
v.salario_fixo,
salario_fixo + (v.comissao/100*SUM(nf.valor)) "salarioPos_comissao"
FROM vendedores v INNER JOIN nf_vendas nf
ON (v.id_vendedor=nf.id_vendedor)
GROUP BY v.id_vendedor

#8.Listar todos os vendedores que tiveram a media
#de vendas maior do que a media geral de vendas 
#de toda a loja.
Código      Nome       Media_Vendas
		       R$ 0.000,00

SELECT v.id_vendedor "codigo", v.nome,
FORMAT(AVG(nf.valor),2,"de_DE") "media_vendas"
FROM vendedores v INNER JOIN nf_vendas nf
ON (v.id_vendedor=nf.id_vendedor) 
GROUP BY v.id_vendedor
HAVING AVG(nf.valor) > (SELECT AVG(valor) FROM nf_vendas)

#9.Listar todos os produtos cujo preço de venda
#é maior do que a media entre todos os preços 
#de venda dos produtos da loja.  
Código    Descritivo   Preço_Venda   Categoria
                       R$ 0.000,00   descritivo           

SELECT p.id_produto "codigo", p.descritivo,
p.venda "preco_venda", c.descritivo "categoria"
FROM produtos p INNER JOIN categorias c
ON (p.id_categoria=c.id_categoria)
WHERE p.venda > (SELECT AVG(venda) FROM produtos)

#10.Atualizar o preço de venda de todos os produtos
#que nunca foram vendidos. Dar um desconto de 20% 
#no preço de venda.

UPDATE produtos SET venda = venda*0.80
WHERE id_produto IN (SELECT p.id_produto FROM
produtos p LEFT JOIN itens_nfv iv
ON (p.id_produto=iv.id_produto
WHERE iv.id_produto IS NULL)
     