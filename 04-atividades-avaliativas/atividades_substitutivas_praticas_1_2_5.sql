-- =====================================================================
-- SISTEMAS DE INFORMACAO - CONSULTA SQL AVANCADO
-- ATIVIDADES SUBSTITUTIVAS - PRATICAS 1, 2 E 5
-- PROF. GUSTAVO DIAS | luizdias@univas.edu.br
-- =====================================================================
--
-- ORIENTACOES GERAIS
-- Esta atividade substitui as praticas indicadas abaixo, conforme a
-- necessidade individual de cada aluno.
-- A entrega devera ser INDIVIDUAL, em um unico arquivo .sql, contendo:
--   1. identificacao do aluno;
--   2. resolucao completa dos exercicios da(s) pratica(s) pendente(s);
--   3. comandos SQL executaveis e organizados por questao.
--
-- PRAZO: ate 05/12/2026.
-- ENVIO: encaminhar o arquivo .sql para luizdias@univas.edu.br.
-- IMPORTANTE: resolva somente os grupos de exercicios correspondentes
-- as suas pendencias, relacionados logo abaixo.
--
-- ALUNOS COM PENDENCIAS
--
-- PRATICA 1: Andrey, Gabriel Silva Machado, Matheus Henrique,
--            Natanael, Ryan e Wilton.
--
-- PRATICA 2: Miguel, Ryan, Wilton e Yara.
--
-- PRATICA 5: Andrey, Gabriel Bueno, Matheus Henrique e Wilton.
--
-- A relacao considera exclusivamente notas iguais a zero. Breno e
-- Flavio foram desconsiderados, conforme orientacao do professor.
--
-- IDENTIFICACAO DO ALUNO:
-- NOME:
-- PRATICAS A SEREM ENTREGUES:
--
-- =====================================================================
-- MODELO DE DADOS UNICO - SISTEMA COMERCIAL
-- =====================================================================
--
-- Utilize o mesmo modelo e os mesmos registros para resolver todos os
-- exercicios. O cenario representa uma empresa que vende produtos.
--
-- REGRAS DE NEGOCIO:
-- 1. Um cliente pode realizar varios pedidos; cada pedido pertence a
--    um unico cliente.
-- 2. Cada pedido e registrado por um vendedor.
-- 3. Um pedido possui um ou mais itens; cada item referencia um produto.
-- 4. Cada produto pertence a uma categoria.
-- 5. O valor de um item e quantidade * preco_unitario.
-- 6. O valor de um pedido e a soma dos valores de seus itens.
--
-- AMBIENTE: script elaborado para PostgreSQL.
-- Execute a preparacao uma unica vez antes de resolver os exercicios.
-- Caso o schema ja exista, remova-o somente se desejar recriar todo o
-- ambiente e perder os dados anteriormente armazenados.
--
-- DROP SCHEMA IF EXISTS substitutiva_sql CASCADE;
CREATE SCHEMA IF NOT EXISTS substitutiva_sql;
SET search_path TO substitutiva_sql;

-- ---------------------------------------------------------------------
-- TABELA CLIENTE
-- ---------------------------------------------------------------------
CREATE TABLE cliente (
    id INT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    cidade VARCHAR(50),
    uf CHAR(2)
);

INSERT INTO cliente (id, nome, cidade, uf) VALUES
(1, 'Ana Souza', 'Pouso Alegre', 'MG'),
(2, 'Bruno Lima', 'Pocos de Caldas', 'MG'),
(3, 'Carla Mendes', 'Sao Paulo', 'SP'),
(4, 'Diego Alves', 'Campinas', 'SP'),
(5, 'Elisa Costa', 'Belo Horizonte', 'MG'),
(6, 'Felipe Rocha', 'Curitiba', 'PR');

-- ---------------------------------------------------------------------
-- TABELA VENDEDOR
-- ---------------------------------------------------------------------
CREATE TABLE vendedor (
    id INT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    setor VARCHAR(40)
);

INSERT INTO vendedor (id, nome, setor) VALUES
(1, 'Marcos Silva', 'Interno'),
(2, 'Paula Reis', 'Externo'),
(3, 'Renato Costa', 'Interno'),
(4, 'Sonia Martins', 'Corporativo');

-- ---------------------------------------------------------------------
-- TABELA CATEGORIA
-- ---------------------------------------------------------------------
CREATE TABLE categoria (
    id INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

INSERT INTO categoria (id, nome) VALUES
(1, 'Informatica'),
(2, 'Escritorio'),
(3, 'Acessorios'),
(4, 'Mobiliario'),
(5, 'Telefonia');

-- ---------------------------------------------------------------------
-- TABELA PRODUTO
-- ---------------------------------------------------------------------
CREATE TABLE produto (
    id INT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id)
);

INSERT INTO produto (id, nome, id_categoria) VALUES
(1, 'Notebook', 1),
(2, 'Monitor', 1),
(3, 'Teclado', 3),
(4, 'Mouse', 3),
(5, 'Cadeira', 4),
(6, 'Papel A4', 2),
(7, 'Caneta', 2),
(8, 'Webcam', 1),
(9, 'Headset', 3);

-- ---------------------------------------------------------------------
-- TABELA PEDIDO
-- ---------------------------------------------------------------------
CREATE TABLE pedido (
    id INT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    id_cliente INT NOT NULL,
    id_vendedor INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id),
    FOREIGN KEY (id_vendedor) REFERENCES vendedor(id)
);

INSERT INTO pedido (id, data_pedido, id_cliente, id_vendedor) VALUES
(1001, '2026-10-01', 1, 1),
(1002, '2026-10-02', 2, 2),
(1003, '2026-10-03', 1, 1),
(1004, '2026-10-04', 3, 3),
(1005, '2026-10-05', 4, 2),
(1006, '2026-10-06', 5, 1),
(1007, '2026-10-07', 2, 3),
(1008, '2026-10-08', 3, 2);

-- ---------------------------------------------------------------------
-- TABELA ITEM_PEDIDO
-- ---------------------------------------------------------------------
CREATE TABLE item_pedido (
    id INT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0),
    FOREIGN KEY (id_pedido) REFERENCES pedido(id),
    FOREIGN KEY (id_produto) REFERENCES produto(id)
);

INSERT INTO item_pedido
    (id, id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1001, 1, 1, 3500.00),
(2, 1001, 3, 2, 120.00),
(3, 1002, 2, 1, 950.00),
(4, 1002, 4, 2, 80.00),
(5, 1003, 1, 1, 3450.00),
(6, 1003, 5, 1, 780.00),
(7, 1004, 6, 10, 32.00),
(8, 1004, 7, 20, 3.50),
(9, 1005, 2, 2, 920.00),
(10, 1005, 3, 1, 125.00),
(11, 1006, 5, 2, 760.00),
(12, 1006, 6, 5, 30.00),
(13, 1007, 4, 3, 75.00),
(14, 1007, 7, 50, 3.00),
(15, 1008, 1, 1, 3490.00),
(16, 1008, 8, 1, 210.00);

-- =====================================================================
-- PRATICA 1 - FUNDAMENTOS: DDL, DML E CONSULTAS BASICAS
-- Resolva os cinco exercicios abaixo somente se tiver pendencia na
-- Pratica 1. Utilize o modelo de dados ja criado.
-- =====================================================================

-- EXERCICIO 1.1 - CONSULTA E PROJECAO DE COLUNAS
-- Apresente o nome, a cidade e a UF de todos os clientes.
-- Renomeie as colunas do resultado para nome_cliente, municipio e estado.
-- Ordene o resultado pelo nome do cliente em ordem alfabetica.

-- EXERCICIO 1.2 - FILTRO DE REGISTROS
-- Liste os produtos cujo identificador de categoria seja 1 ou 3.
-- Apresente id, nome e id_categoria. Ordene pelo nome do produto.
-- Utilize uma condicao WHERE adequada, sem listar manualmente os nomes.

-- EXERCICIO 1.3 - INSERCAO DE DADOS
-- Cadastre um novo cliente com os seguintes dados:
-- id = 7, nome = 'Mariana Costa', cidade = 'Varginha', uf = 'MG'.
-- Em seguida, escreva um SELECT para comprovar que o registro foi inserido.
-- Nao altere nem exclua os registros originais.

-- EXERCICIO 1.4 - ATUALIZACAO DE DADOS
-- Altere o setor do vendedor de identificador 4 para 'Regional'.
-- Apresente um SELECT que permita verificar o valor atualizado.
-- Utilize WHERE para garantir que somente o vendedor indicado seja alterado.

-- EXERCICIO 1.5 - EXCLUSAO CONTROLADA
-- Exclua o cliente de identificador 7, cadastrado no exercicio 1.3.
-- Antes da exclusao, consulte o registro para confirmar sua existencia.
-- Depois, execute um SELECT para demonstrar que o registro nao existe mais.
-- Explique em comentario SQL por que nao seria adequado excluir um cliente
-- que ja possua pedidos relacionados.

-- =====================================================================
-- PRATICA 2 - CONSULTAS, JUNCOES E FUNCOES DE AGREGACAO
-- Resolva os cinco exercicios abaixo somente se tiver pendencia na
-- Pratica 2. Utilize o mesmo modelo de dados.
-- =====================================================================

-- EXERCICIO 2.1 - INNER JOIN
-- Apresente o numero do pedido, a data do pedido, o nome do cliente e
-- o nome do vendedor responsavel. Mostre somente pedidos que possuam
-- correspondencia nas tabelas cliente e vendedor.
-- Ordene pela data do pedido, da mais recente para a mais antiga.

-- EXERCICIO 2.2 - LEFT JOIN
-- Apresente todos os clientes e seus respectivos pedidos.
-- Clientes sem pedidos tambem devem aparecer.
-- Exiba o nome do cliente, o numero do pedido e a data do pedido.
-- Ordene pelo nome do cliente e pelo numero do pedido.
-- Explique em comentario SQL por que INNER JOIN nao atenderia ao requisito.

-- EXERCICIO 2.3 - GROUP BY E COUNT
-- Apresente o nome de cada vendedor e a quantidade de pedidos registrados.
-- Inclua vendedores que ainda nao tenham registrado pedidos, caso existam.
-- O resultado deve conter uma linha por vendedor e apresentar zero quando
-- nao houver pedidos. Utilize LEFT JOIN, COUNT e GROUP BY.

-- EXERCICIO 2.4 - SUM E AGRUPAMENTO
-- Apresente o nome de cada produto e o total de unidades vendidas.
-- Considere a soma da coluna quantidade em item_pedido.
-- Inclua produtos sem vendas, caso existam, apresentando total igual a zero.
-- Ordene pelo total de unidades vendidas em ordem decrescente.

-- EXERCICIO 2.5 - CONSULTA COM MULTIPLAS JUNCOES E AGREGACAO
-- Apresente, para cada pedido, o numero do pedido, nome do cliente,
-- nome do vendedor e valor total do pedido.
-- Calcule o valor total pela soma de quantidade * preco_unitario.
-- Garanta que cada pedido apareca uma unica vez.
-- Ordene pelo valor total em ordem decrescente.

-- =====================================================================
-- PRATICA 5 - CASE, COALESCE, VIEW, PROCEDURES E TRIGGERS
-- Resolva os cinco exercicios abaixo somente se tiver pendencia na
-- Pratica 5. Utilize o mesmo modelo de dados.
-- =====================================================================

-- EXERCICIO 5.1 - CASE E CLASSIFICACAO
-- Apresente numero do pedido, nome do cliente, valor total e classificacao.
-- Classifique os pedidos conforme o valor total:
--   * igual ou superior a R$ 3.000,00: 'Alto valor';
--   * de R$ 1.000,00 ate R$ 2.999,99: 'Medio valor';
--   * abaixo de R$ 1.000,00: 'Baixo valor'.
-- Utilize CASE e garanta uma linha por pedido.

-- EXERCICIO 5.2 - COALESCE E LEFT JOIN
-- Apresente todas as categorias e a quantidade de produtos associados.
-- Categorias sem produtos devem aparecer com quantidade igual a zero.
-- Utilize LEFT JOIN, COUNT e COALESCE (quando necessario) para tratar
-- valores nulos. Ordene pela quantidade de produtos, da maior para a menor.

-- EXERCICIO 5.3 - CRIACAO DE VIEW
-- Crie uma VIEW chamada vw_resumo_pedidos contendo:
-- numero_pedido, data_pedido, nome_cliente, nome_vendedor e valor_total.
-- O valor_total deve ser calculado pela soma de quantidade * preco_unitario.
-- Em seguida, consulte a VIEW apresentando somente pedidos com valor total
-- superior a R$ 1.000,00, em ordem decrescente de valor.
-- Inclua no arquivo tanto o CREATE VIEW quanto o SELECT de consulta.

-- EXERCICIO 5.4 - PROCEDURE
-- Crie uma procedure chamada sp_atualizar_setor_vendedor que receba:
--   p_id_vendedor INT;
--   p_novo_setor VARCHAR(40).
-- A procedure devera atualizar o setor do vendedor informado.
-- Execute a procedure para alterar o setor do vendedor 2 para 'Corporativo'.
-- Em seguida, consulte a tabela vendedor para comprovar a alteracao.
-- Utilize a sintaxe de procedures do PostgreSQL (CREATE PROCEDURE e CALL).

-- EXERCICIO 5.5 - TRIGGER
-- Implemente um mecanismo de auditoria para registrar inclusoes de itens
-- de pedido. Para isso:
--   1. Crie uma tabela auditoria_item_pedido com id, id_item_pedido,
--      operacao e data_hora.
--   2. Crie uma funcao PL/pgSQL que, ao receber uma inclusao em item_pedido,
--      grave na tabela de auditoria o identificador do item, a operacao
--      'INSERT' e o momento da inclusao.
--   3. Crie uma trigger AFTER INSERT na tabela item_pedido que execute
--      essa funcao.
--   4. Insira um novo item de pedido utilizando um identificador ainda
--      nao utilizado e consulte a tabela de auditoria para comprovar
--      que a trigger foi acionada.
--
-- ATENCAO: a funcao da trigger deve retornar NEW.

-- =====================================================================
-- FIM DA ATIVIDADE
-- =====================================================================
