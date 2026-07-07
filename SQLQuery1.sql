CREATE DATABASE Bancovetor;

use Bancovetor;

create table agencias(
id-agencia int primary key identity(1,1),
nome_agencia varchar (50) not null,
codigo)_agencia varchar (29) unique,
endereço varchar(30),
telefone varchar(90) unique,
);


create table clientes(
id_cliente int primary key identity(1,1),
nome_cliente varchar (50),
cpf varchar (40) unique,
email varchar(50),
telefone varchar(35),
id_agencia varchar(30),
);


create table funcionarios(
id_funcionario int primary key identity(1,1),
nome varchar(30),
cpf char (28) unique,
email varchar (40)unique,
cargo varchar(30),
id_agencia char (40),
);

create table contas(
id_conta  int primary key identity(1,1),
numero_conta char(30) unique,
tipo_conta varchar(300),
saldo char (50),
id_cliente varchar(30),
id_agencia char(30),
);

create table transaçoes(
id_transacao int primary key identity(1,1),
id_conta int foreign key (id_conta) references contas(id_conta),
id_funcionario int foreign key (id_funcionario) references funcionarios (id_funcionario),
tipo_transacao int,
valor  varchar(30),
data_transacao date,
);

create table imprestimo(
id_emprestimo int primary key identity(1,1),
id_cliente int,
valor_solicitado char,
data_solicitacao date,
status_emprestimo varchar (40),
);

create table parcelasEmprestimo(
id_parcela int primary key identity(1,1),
id_emprestimo INT ,
numero_parcela CHAR (30),
valor_parcela CHAR (30),
data_vencimento DATE,
status_pagamento VARCHAR(30),
);


INSERT INTO agencias(NOME,NUMERO,ENDEREÇO,TELEFONE)VALUES('Agência Centro','AG001','Rua das Flores, 100 - Centro','(68)3223-1000'),
INSERT INTO agencias(NOME,NUMERO,ENDEREÇO,TELEFONE)VALUES('Agência Bosque','AG002','Av. Ceará, 850 - Bosque','(68)3223-2000'),
INSERT INTO agencias(NOME,NUMERO,ENDEREÇO,TELEFONE)VALUES('Agência Sul','AG003','Rua Rio Branco, 320 - Sul','(68)3223-3000'),




INSERT INTO clientes (id_cliente,nome_cliente,cpf,email,telefone,id_agencia) VALUES('João Pereira','111.222.333-44','joao.pereira@email.com','(68)99911-1111',1),
INSERT INTO clientes (id_cliente,nome_cliente,cpf,email,telefone,id_agencia) VALUES('Maria Fernandes','222.333.444-55','maria.fernandes@email.com','(68)99922-2222',1),
INSERT INTO clientes (id_cliente,nome_cliente,cpf,email,telefone,id_agencia) VALUES('Pedro Almeida','333.444.555-66','pedro.almeida@email.com','(68)99933-3333',2)
INSERT INTO clientes (id_cliente,nome_cliente,cpf,email,telefone,id_agencia) VALUES('Ana Costa','444.555.666-77','ana.costa@email.com','(68)99944-4444',2),
INSERT INTO clientes (id_cliente,nome_cliente,cpf,email,telefone,id_agencia) VALUES('Beatriz Rocha','666.777.888-99','beatriz.rocha@email.com','(68)99966-6666',3);
INSERT INTO clientes (id_cliente,nome_cliente,cpf,email,telefone,id_agencia) VALUES('Lucas Martins','555.666.777-88','lucas.martins@email.com','(68)99955-5555',3),



INSERT INTO funcionarios(id_funcionario,nome,cpf,email,cargo,id_agencia)VALUES('Carlos Nogueira','777.888.999-00','carlos.nogueira@bancovetor.com','Gerente',1),
INSERT INTO funcionarios(id_funcionario,nome,cpf,email,cargo,id_agencia)VALUES('Fernanda Lima','888.999.000-11','fernanda.lima@bancovetor.com','Caixa',1), 
INSERT INTO funcionarios(id_funcionario,nome,cpf,email,cargo,id_agencia)VALUES('Rafael Souza','999.000.111-22','rafael.souza@bancovetor.com','Caixa',2),
INSERT INTO funcionarios(id_funcionario,nome,cpf,email,cargo,id_agencia)VALUES('Juliana Alves','000.111.222-33','juliana.alves@bancovetor.com','Gerente',3);


  
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10001-1','CORRENTE',2500.00,1,1),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10002-2','POUPANCA',5400.00,1,1),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10003-3','CORRENTE',1200.50,2,1),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10004-4','CORRENTE',890.00,3,2),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10005-5','POUPANCA',3200.00,4,2),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10006-6','CORRENTE',150.75,5,3),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10007-7','POUPANCA',7600.00,5,3),
INSERT INTO contas(id_conta,numero_conta,tipo_conta,saldo,id_cliente,id_agencia) values('10008-8','CORRENTE',4300.20,6,3);




insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(1,2,'DEPOSITO',500.00,'2026-06-01'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(5,3,'TRANSFERENCIA',400.00,'2026-06-04'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(1,2,'SAQUE',200.00,'2026-06-02'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(4,3,'DEPOSITO',300.00,'2026-06-03'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(2,1,'DEPOSITO',1000.00,'2026-06-02'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(3,2,'SAQUE',150.00,'2026-06-03'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(6,4,'DEPOSITO',150.75,'2026-06-04'), 
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(7,4,'SAQUE',600.00,'2026-06-05'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(8,4,'DEPOSITO',900.20,'2026-06-05'), 
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(2,1,'SAQUE',250.00,'2026-06-06'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(3,2,'DEPOSITO',700.00,'2026-06-06'),
insert into transaçoes(id_transacao,id_conta,id_funcionario,tipo_transacao,valor,data_transacao) values(5,3,'SAQUE',180.00,'2026-06-07');



insert into imprestimo(id_emprestimo,id_cliente,valor_solicitado,data_solicitacao,status_emprestimo)values(2,15000.00,'2026-05-10','APROVADO'),
insert into imprestimo(id_emprestimo,id_cliente,valor_solicitado,data_solicitacao,status_emprestimo) values(4,8000.00,'2026-05-15','PENDENTE'),
insert into imprestimo(id_emprestimo,id_cliente,valor_solicitado,data_solicitacao,status_emprestimo)values(6,25000.00,'2026-05-20','NEGADO');




 insert into parcelasEmprestimo(id_parcela,id_emprestimo,numero_parcela,valor_parcela,data_vencimento,status_pagamento)values (1,1,1350.00,'2026-06-10'
 insert into parcelasEmprestimo(id_parcela,id_emprestimo,numero_parcela,valor_parcela,data_vencimento,status_pagamento)values(1,2,1350.00,'2026-07-10','PENDENTE'),
 insert into parcelasEmprestimo(id_parcela,id_emprestimo,numero_parcela,valor_parcela,data_vencimento,status_pagamento)values(2,1,720.00,'2026-06-15','PENDENTE'),
 insert into parcelasEmprestimo(id_parcela,id_emprestimo,numero_parcela,valor_parcela,data_vencimento,status_pagamento)values(2,2,720.00,'2026-07-15','PENDENTE'), 
 insert into parcelasEmprestimo(id_parcela,id_emprestimo,numero_parcela,valor_parcela,data_vencimento,status_pagamento)values(1,3,1350.00,'2026-08-10','PENDENTE'),
 insert into parcelasEmprestimo(id_parcela,id_emprestimo,numero_parcela,valor_parcela,data_vencimento,status_pagamento)values(2,3,720.00,'2026-08-15','PENDENTE');



 