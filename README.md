# Desafio de Controle de Transações e Backup no MySQL

## Descrição

Projeto desenvolvido como parte da Formação SQL Database Specialist da DIO.

O objetivo deste desafio foi aplicar conceitos de controle de transações em bancos de dados relacionais utilizando MySQL, além de realizar operações de backup e recuperação do banco de dados.

O banco utilizado foi baseado no projeto de E-commerce desenvolvido anteriormente na formação.

---

## Objetivos do Desafio

- Implementar transações utilizando MySQL;
- Utilizar COMMIT e ROLLBACK;
- Aplicar SAVEPOINT para controle parcial de transações;
- Criar procedures com tratamento de exceções;
- Realizar backup do banco de dados;
- Documentar o processo de recovery.

---

## Estrutura do Repositório

```text
├── README.md
├── 01_transacoes.sql
├── 02_procedure.sql
├── 03_backup_recovery.sql
└── Dump20261215.sql
```

---

## Parte 1 - Transações

Foram realizados testes de controle transacional utilizando:

- SET autocommit = 0;
- START TRANSACTION;
- COMMIT;
- ROLLBACK;
- SAVEPOINT.

### Operações executadas

- Inserção de registros com confirmação através de COMMIT;
- Cancelamento de alterações com ROLLBACK;
- Utilização de SAVEPOINT para recuperação parcial da transação.

---

## Parte 2 - Procedure com Tratamento de Erros

Foi criada a procedure:

```sql
sp_inserir_cliente
```

Implementando:

- START TRANSACTION;
- SAVEPOINT;
- COMMIT;
- ROLLBACK;
- DECLARE EXIT HANDLER FOR SQLEXCEPTION.

A procedure foi executada com sucesso e os registros foram persistidos na tabela `clients`.

---

## Parte 3 - Backup e Recovery

O backup do banco de dados foi realizado através do MySQL Workbench utilizando os recursos:

- Dump Stored Procedures and Functions;
- Dump Events;
- Dump Triggers.

Além disso, foram documentados os comandos equivalentes utilizando o utilitário `mysqldump`.

### Exemplo de Backup

```bash
mysqldump -u root -p ecommerce > ecommerce_backup.sql
```

### Exemplo de Recovery

```sql
CREATE DATABASE ecommerce_restore;
```

```bash
mysql -u root -p ecommerce_restore < ecommerce_backup.sql
```

---

## Tecnologias Utilizadas

- MySQL Server 8
- MySQL Workbench
- Git
- GitHub

---

## Autor

Ronaldo Oliveira

---

## Repositório Relacionado

Projeto utilizado como base para o banco de dados:

- Projeto Lógico de E-commerce
