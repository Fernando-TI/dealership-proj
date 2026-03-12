
--1 Buscar todos os veiculos disponíveis
	SELECT marca, modelo, ano, cor, preco FROM veiculos
	WHERE status = 'Disponivel'
	ORDER BY preco DESC;

--2 Filtrar somente os sedãs
	SELECT marca, modelo, ano FROM veiculos 
	WHERE tipo_carroceria ILIKE 'sedan' OR 
	tipo_carroceria ILIKE 'sedã';

--3 Ver o valor total em estoque na concessionaria
	SELECT SUM(preco) AS valor_total_estoque
	FROM veiculos;	


