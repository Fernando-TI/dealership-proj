
CREATE TABLE veiculos ( 
	id SERIAL PRIMARY KEY,
	marca VARCHAR(50) NOT NULL,
	modelo VARCHAR(50) NOT NULL,
	cor VARCHAR(20),
	tipo_carroceria VARCHAR(20) DEFAULT 'Sedã',
	tem_corrente_comando BOOLEAN DEFAULT TRUE,
	ano_fabricacao INT NOT NULL,
	preco DECIMAL(10,2) NOT NULL, 
	status VARCHAR(20) DEFAULT 'Disponivel' -- Disponivel, Vendido, Manutenção

);

CREATE TABLE clientes (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(80) NOT NULL,
	cpf VARCHAR(14) UNIQUE NOT NULL,
	telefone VARCHAR(20) UNIQUE,
	estado_civil VARCHAR(15)
);


CREATE TABLE vendas (
	id SERIAL PRIMARY KEY,
	veiculo_id INT REFERENCES veiculos(id),
	cliente_id INT REFERENCES clientes(id),
	data_venda TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	valor_final DECIMAL(10,2)
);






