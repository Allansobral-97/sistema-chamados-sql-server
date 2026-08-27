# Sistema de Chamados de Suporte Técnico — SQL Server

Projeto de banco de dados relacional desenvolvido para praticar conceitos fundamentais de SQL Server por meio de um sistema de gerenciamento de chamados de suporte técnico.

O banco permite cadastrar clientes, técnicos e categorias, registrar chamados, atribuir responsáveis e armazenar as interações realizadas durante o atendimento.

## Objetivo

Aplicar conhecimentos de modelagem e manipulação de bancos de dados relacionais em um cenário próximo à rotina de uma equipe de suporte técnico.

## Funcionalidades

- Cadastro de clientes e técnicos;
- Cadastro de categorias de atendimento;
- Abertura e acompanhamento de chamados;
- Classificação por prioridade e status;
- Atribuição de técnicos aos chamados;
- Registro de interações durante o atendimento;
- Consulta de chamados com informações relacionadas;
- Contagem e agrupamento de chamados por status;
- Cálculo do tempo de resolução dos chamados encerrados.

## Conceitos praticados

- Criação de banco de dados e tabelas;
- Tipos de dados do SQL Server;
- Chaves primárias e estrangeiras;
- Relacionamentos entre tabelas;
- Restrições `NOT NULL`, `UNIQUE`, `DEFAULT` e `CHECK`;
- Comandos `INSERT`, `SELECT`, `UPDATE` e `DELETE`;
- Alteração de estruturas com `ALTER TABLE`;
- Filtros com `WHERE`;
- Ordenação com `ORDER BY`;
- Relacionamentos com `INNER JOIN` e `LEFT JOIN`;
- Agrupamentos com `GROUP BY` e `COUNT`;
- Funções de data como `DATEDIFF`.

## Tecnologias utilizadas

- SQL Server;
- SQL Server Management Studio (SSMS);
- SQL.

## Estrutura do projeto

```text
sistema-chamados-sql-server/
├── README.md
├── sql/
│   ├── 01_criar_banco.sql
│   ├── 02_criar_tabelas.sql
│   ├── 03_inserir_dados.sql
│   ├── 04_consultas.sql
│   └── 05_alteracoes.sql
└── imagens/
    ├── diagrama.png
    └── resultado-consulta.png
```

## Organização dos scripts

| Arquivo | Descrição |
|---|---|
| `01_criar_banco.sql` | Cria o banco de dados `BancoSuporteTI` |
| `02_criar_tabelas.sql` | Cria as tabelas, chaves e relacionamentos |
| `03_inserir_dados.sql` | Insere dados fictícios para testes |
| `04_consultas.sql` | Reúne consultas e exemplos de análise |
| `05_alteracoes.sql` | Contém exemplos de alterações e atualizações |

## Modelo do banco de dados

O projeto possui as seguintes entidades:

- **Clientes:** pessoas ou empresas que solicitam atendimento;
- **Técnicos:** profissionais responsáveis pelo suporte;
- **Categorias:** classificação do tipo de problema;
- **Chamados:** solicitações de suporte registradas;
- **Interações:** atualizações e mensagens relacionadas aos chamados.

Principais relacionamentos:

- Um cliente pode abrir vários chamados;
- Um técnico pode atender vários chamados;
- Uma categoria pode ser utilizada em vários chamados;
- Um chamado pode possuir várias interações;
- Um chamado pode permanecer temporariamente sem técnico atribuído.

## Como executar

1. Abra o SQL Server Management Studio;
2. Conecte-se à sua instância do SQL Server;
3. Abra os arquivos da pasta `sql`;
4. Execute os arquivos na ordem numérica:
   1. `01_criar_banco.sql`;
   2. `02_criar_tabelas.sql`;
   3. `03_inserir_dados.sql`;
   4. `04_consultas.sql`;
   5. `05_alteracoes.sql`, opcionalmente.

## Exemplo de consulta

```sql
SELECT
    ch.id_chamado,
    ch.titulo,
    cl.nome AS cliente,
    te.nome AS tecnico,
    ca.nome AS categoria,
    ch.prioridade,
    ch.status
FROM Chamados AS ch
INNER JOIN Clientes AS cl
    ON ch.id_cliente = cl.id_cliente
LEFT JOIN Tecnicos AS te
    ON ch.id_tecnico = te.id_tecnico
INNER JOIN Categorias AS ca
    ON ch.id_categoria = ca.id_categoria
ORDER BY ch.id_chamado;
```

O `INNER JOIN` é utilizado quando o chamado precisa ter um cliente e uma categoria correspondentes. O `LEFT JOIN` mantém no resultado os chamados que ainda não possuem um técnico atribuído.

## Observações

- Todos os nomes e dados presentes no projeto são fictícios;
- O projeto possui finalidade educacional e de portfólio;
- Os scripts foram desenvolvidos para SQL Server e podem exigir adaptações em outros bancos de dados.

## Autor

Desenvolvido por **Allan Sobral** como projeto de estudos em SQL Server e suporte técnico.
