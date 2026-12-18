Sistema de E-commerce

1. Descrição do Projeto

O projeto consiste na criação de um banco de dados para um sistema de e-commerce (loja virtual).

O objetivo é organizar e armazenar informações sobre clientes, produtos, categorias, endereços, pedidos, pagamentos e avaliações, facilitando o controle das vendas e a consulta dos dados.

2. Problema que o Sistema Busca Resolver

Uma loja virtual precisa organizar diversas informações, como os dados dos clientes, os produtos disponíveis, os pedidos realizados e os pagamentos.

Sem um banco de dados organizado, essas informações podem ficar desorganizadas ou duplicadas.

Com este projeto, é possível armazenar e relacionar essas informações de maneira estruturada.

3. Regras de Negócio

- Um cliente pode realizar vários pedidos.
- Cada pedido pertence a um único cliente.
- Um cliente pode possuir vários endereços.
- Cada endereço pertence a um único cliente.
- Uma categoria pode possuir vários produtos.
- Cada produto pertence a uma única categoria.
- Um pedido pode possuir vários produtos.
- Um produto pode estar presente em vários pedidos.
- Cada item de pedido registra a quantidade e o preço do produto.
- Cada pedido possui um pagamento.
- Cada pagamento pertence a um único pedido.
- Um pedido está associado a um endereço de entrega.
- Um cliente pode avaliar diferentes produtos.
- Cada avaliação pertence a um cliente e a um produto.

4. Diagrama Relacional

O diagrama abaixo representa as oito tabelas do banco de dados, seus principais atributos e os relacionamentos entre elas.

erDiagram
    CLIENTE ||--o{ ENDERECO : possui
    CLIENTE ||--o{ PEDIDO : realiza
    CLIENTE ||--o{ AVALIACAO_PRODUTO : faz

    ENDERECO ||--o{ PEDIDO : recebe

    CATEGORIA ||--o{ PRODUTO : possui

    PEDIDO ||--|| PAGAMENTO : possui
    PEDIDO ||--o{ ITEM_PEDIDO : contem

    PRODUTO ||--o{ ITEM_PEDIDO : aparece
    PRODUTO ||--o{ AVALIACAO_PRODUTO : recebe

    CLIENTE {
        char cpf PK
        varchar nome
        varchar email
        varchar telefone
        timestamp data_cadastro
    }

    CATEGORIA {
        int id_categoria PK
        varchar nome
        varchar descricao
        boolean ativo
    }

    PRODUTO {
        int id_produto PK
        int id_categoria FK
        varchar nome
        decimal preco
        int estoque
    }

    ENDERECO {
        int id_endereco PK
        char cpf FK
        varchar rua
        varchar cidade
        char estado
        char cep
    }

    PEDIDO {
        int id_pedido PK
        char cpf FK
        int id_endereco FK
        timestamp data_pedido
        varchar status
        decimal valor_total
    }

    PAGAMENTO {
        int id_pagamento PK
        int id_pedido FK
        varchar forma_pagamento
        decimal valor
        varchar status
    }

    ITEM_PEDIDO {
        int id_item PK
        int id_pedido FK
        int id_produto FK
        int quantidade
        decimal preco_unitario
    }

    AVALIACAO_PRODUTO {
        int id_avaliacao PK
        char cpf FK
        int id_produto FK
        tinyint nota
        varchar comentario
    }

5. Descrição das Tabelas

O banco de dados possui oito tabelas:

1. CLIENTE: armazena os dados dos clientes.
2. CATEGORIA: organiza os produtos por categorias.
3. PRODUTO: armazena informações dos produtos, preços e estoque.
4. ENDERECO: registra os endereços dos clientes.
5. PEDIDO: registra as compras realizadas pelos clientes.
6. PAGAMENTO: armazena as informações dos pagamentos.
7. ITEM_PEDIDO: registra os produtos e as quantidades de cada pedido.
8. AVALIACAO_PRODUTO: registra as notas e os comentários dos clientes sobre os produtos.

6. Implementação do Banco de Dados

A implementação foi realizada utilizando SQL, com os comandos divididos em três arquivos.

6.1 script-ddl.sql — Estrutura do Banco

Responsável pela criação das oito tabelas, definição das colunas, chaves primárias, chaves estrangeiras e restrições.

Também contém alterações na estrutura do banco utilizando o comando ALTER TABLE.

6.2 script-dml.sql — Manipulação dos Dados

Responsável por inserir, atualizar e excluir informações do banco de dados.

Foram utilizados os comandos:

- INSERT: inserir registros.
- UPDATE: atualizar registros.
- DELETE: excluir registros.

Cada tabela recebe inicialmente cinco registros, totalizando quarenta registros inseridos.

6.3 script-dql.sql — Consultas e Relatórios

Responsável por consultar e analisar as informações armazenadas no banco de dados.

Foram utilizadas consultas com SELECT, relacionamentos entre tabelas com JOIN e funções de agrupamento para gerar relatórios.

O arquivo apresenta consultas para investigar dados antes das alterações e exclusões, além de relatórios gerenciais sobre pedidos, clientes e vendas por categoria.

7. Tecnologias Utilizadas

- MySQL 8.0+
- Linguagem SQL
- GitHub

8. Ordem de Execução

Para executar o projeto corretamente, deve-se seguir esta sequência:

1. Executar o arquivo script-ddl.sql.
2. Executar os comandos INSERT do script-dml.sql.
3. Executar as consultas de investigação do script-dql.sql.
4. Executar os comandos UPDATE e DELETE do script-dml.sql.
5. Executar os relatórios finais do script-dql.sql.

Observação: os comandos INSERT não devem ser executados repetidamente sem limpar ou recriar os dados, pois podem gerar conflitos de chaves primárias.

9. Objetivo Final

O projeto demonstra a criação e a utilização de um banco de dados para uma loja virtual, permitindo organizar informações, relacionar tabelas, manipular registros e gerar consultas e relatórios.
