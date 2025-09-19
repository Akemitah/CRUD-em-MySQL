#Criando Database
create database salao;
use salao;

#Criação de tabelas

create table funcionarios(
cod_func int auto_increment primary key UNIQUE,
nome varchar(60) NOT NULL,
pj_mei varchar(60),
especializacao text,
setor varchar (10)
);
alter table funcionarios add column stor varchar(10);

create table clientes(
cod_cliente int auto_increment primary key UNIQUE,
nome varchar(60) NOT NULL,
cpf varchar(60) UNIQUE,
telefone text NOT NULL,
email text,
cidade varchar(60),
idade varchar(5)
);

create table produto(
cod_produto int auto_increment primary key UNIQUE,
nome varchar (40) NOT NULL,
quantidade varchar (30) NOT NULL,
descricao text,
preco double
);


create table servico(
cod_servico int auto_increment primary key UNIQUE,
cod_func int NOT NULL,
descricao text,
preco varchar(10),
foreign key (cod_func) references funcionarios(cod_func)
);

create table agendamento(
cod_agenda int auto_increment primary key UNIQUE,
cod_func int NOT NULL,
cod_servico int NOT NULL,
cod_cliente int NOT NULL,
foreign key (cod_func) references funcionarios(cod_func),
foreign key (cod_servico) references servico(cod_servico),
foreign key (cod_cliente) references clientes(cod_cliente),
horario varchar (10),
dia varchar (10)
);

#Inserção de valores nas tabelas

insert into funcionarios(nome,pj_mei,especializacao,setor)
values 
("Walquiria Batista","467.8623.863-9","Cabeleireira","Cabelo"),
("Mayara Kumasaka","132.9753.87-8","Manicure","Unha"),
("Stella Santos","986.9053.87-8","Manicure","Unha"),
("Bruna Carvalho", "523.8421.712-3", "Cabeleireira", "Cabelo"),
("Tatiane Souza", "129.7534.864-1", "Manicure", "Unha"),
("Renata Alves", "154.2374.901-5", "Cabeleireira", "Cabelo"),
("Camila Mendes", "287.1345.209-8", "Manicure", "Unha"),
("Larissa Monteiro", "482.9031.756-6", "Designer", "Cílios/Sobrancelhas"),
("Giovana Ribeiro", "374.8123.441-9", "Manicure", "Unha"),
("Aline Teixeira", "915.6743.882-1", "Cabeleireira", "Cabelo"),
("Isabela Cunha", "684.2234.145-3", "Designer", "Cílios/Sobrancelhas"),
("Mariana Lopes", "853.3190.704-5", "Manicure", "Unha"),
("Carolina Figueiredo", "732.6581.963-7", "Cabeleireira", "Cabelo");
select*from funcionarios;

insert into clientes(nome,cpf,telefone,email, cidade,idade)
values 
("Janaina Veloso Santos", "125.974.978-96", "11991234-5678", "janaine.veloso@gmail.com", "Santo André","21"),
("Bruno Henrique Alves", "198.453.671-21", "11992345-6789", "bruno.h.alves@gmail.com", "Maúa","32"),
("Camila Souza Rocha", "347.812.569-00", "21993456-7890", "camila.rocha@hotmail.com","São Caetano","54"),
("Felipe Moura Lima", "654.789.123-44", "31994567-8901", "felipe.moura@yahoo.com", "Santo André","17"),
("Mariana Costa Teixeira", "213.984.777-88", "11995678-9012", "mariana.teixeira@gmail.com", "São Paulo","62"),
("Aline Ferreira Duarte", "109.284.365-67", "21996789-0123", "aline.duarte@outlook.com","São Bernardo do Campo","37"),
("João Pedro Silveira", "408.761.943-32", "31997890-1234", "joao.p.silveira@gmail.com","São Caetano","68"),
("Renata Gomes Dias", "367.192.847-01", "11998901-2345", "renata.gomes@hotmail.com", "Santo André","27"),
("Carlos Eduardo Nunes", "721.438.995-18", "11999012-3456", "carlos.edu@gmail.com", "Santo André","18"),
("Fernanda Marques Pinto", "182.736.540-92", "21990123-4567", "fernanda.m.pinto@icloud.com","São Caetano","34"),
("Tatiane Oliveira Lima", "309.874.621-77", "31991234-5678", "tatiane.oliveira@hotmail.com", "Maúa","40"),
("Paulo Ricardo Borges", "847.321.598-63", "11992345-6789", "paulo.borges@gmail.com", "São Bernardo do Campo","20"),
("Luciana Ribeiro Martins", "624.195.387-20", "21993456-7890", "luciana.ribeiro@yahoo.com", "Santo André","35"),
("André Luiz Correia", "312.497.153-84", "31994567-8901", "andre.correia@gmail.com","São Paulo","32"),
("Vanessa Almeida Lopes", "978.621.439-55", "11995678-9012", "vanessa.lopes@outlook.com", "Maúa","41"),
("Diego Henrique Castro", "456.219.780-33", "11996789-0123", "diego.castro@gmail.com", "Santo André","23");
select*from clientes;

INSERT INTO produto (nome, quantidade, descricao, preco)
VALUES 
("Progressiva Orgânica", "13 und", "É um tratamento de alisamento capilar que utiliza ingredientes naturais para suavizar e alisar os cabelos, evitando a utilização de formol e outros químicos agressivos", 159.90),
("Removedor de Cutícula", "25 und", "Produto usado para amolecer e facilitar a remoção da cutícula durante o processo de manicure", 12.90),
("Esmalte Vermelho Clássico", "40 und", "Esmalte de alta durabilidade com acabamento brilhante, cor vibrante", 8.50),
("Creme para Mãos com Uréia", "30 und", "Hidratante potente para mãos ressecadas, com rápida absorção", 16.00),
("Pó Descolorante Azul", "15 und", "Utilizado para descoloração de cabelos, com fórmula que minimiza danos", 24.90),
("Máscara Capilar Reconstrutora", "22 und", "Restaura cabelos danificados com queratina e óleo de argan", 49.00),
("Cera Quente Depilatória", "18 und", "Cera para depilação profissional, ideal para áreas sensíveis", 29.90),
("Toalhas Descartáveis", "100 und", "Toalhas descartáveis para uso único, garantindo higiene no atendimento", 59.00),
("Pincel para Tintura", "50 und", "Pincel resistente para aplicação de coloração ou tratamentos capilares", 5.90),
("Removedor de Esmalte sem Acetona", "35 und", "Ideal para unhas sensíveis, remove o esmalte sem ressecar", 10.00),
("Cola para Cílios Postiços", "20 und", "Adesivo de alta fixação para aplicação de cílios postiços", 21.90),
("Cílios Postiços 3D", "28 und", "Cílios com efeito volumoso e natural para alongamento temporário", 27.90),
("Base Fortalecedora de Unhas", "32 und", "Produto para fortalecer unhas frágeis e quebradiças", 11.50),
("Lixa de Unha Profissional", "80 und", "Lixa dupla face com alta durabilidade, ideal para acabamento fino", 3.50),
("Luvas Descartáveis", "200 und", "Luvas de vinil para procedimentos estéticos e higiene", 49.90),
("Serum Facial Hidratante", "17 und", "Sérum leve para hidratação profunda da pele facial", 39.90),
("Shampoo Antirresíduos", "16 und", "Remove impurezas e resíduos de produtos dos fios antes de tratamentos", 29.90),
("Alicate de Cutícula Inox", "14 und", "Instrumento de precisão para remoção de cutículas, esterilizável", 45.00),
("Spray Finalizador Capilar", "19 und", "Spray fixador com brilho, ideal para penteados e finalizações",22.9);
select*from produto;

insert into servico(cod_func,descricao, preco)
values 
(1, "Progressiva, tratamentos capilares", 'R$ 150,00'),
(2, "Neil Designer", 'R$ 80,00'),
(3, "Neil Designer, manicure, pedicure", 'R$ 130,00'),
(4, "Cachos e Terapia capilares", 'R$ 160,00'),
(5, "Manicure, pedicure", 'R$ 70,00'),
(6, "Tonalização e coloração", 'R$ 120,00'),
(7, "Podologia", 'R$ 90,00'),
(8, "Alongamento de Cílios e Designer de sobrancelhas", 'R$ 150,00'),
(9, "Spa dos pés", 'R$ 110,00'),
(10, "Penteados e dia da noiva", 'R$ 300,00'),
(11, "Alongamento de Cílios e Designer de sobrancelhas", 'R$ 150,00'),
(12, "Pedicure e podologia", 'R$ 100,00'),
(13, "Tratamentos capilares e terapia capilar", 'R$ 140,00');
select*from servico;

insert into agendamento(cod_func,cod_servico, cod_cliente, horario,dia)
values 
(1,1,4,"10h30","10/07/2025"),
(10,10,3,"10h50","10/07/2025"),
(3,3,10,"11h10","10/07/2025"),
(4,4,11,"11h20","10/07/2025"),
(11,11,2,"11h40","10/07/2025"),
(8,8,9,"12h40","10/07/2025"),
(6,6,7,"14h00","10/07/2025"),
(12,12,5,"15h30","10/07/2025"),
(9,9,2,"16h40","10/07/2025"),
(13,13,6,"18h50","10/07/2025"),

#Analise de Dados

#Idade dos clientes 
select nome as "Nome dos Clientes", idade as "Idade dos clientes" from clientes where idade <30; 
select nome as "Nome dos Clientes", idade as "Idade dos clientes" from clientes where idade >30; 
select nome as "Nome dos Clientes", idade as "Idade dos clientes" from clientes where idade <18; 

#Preços dos produtos 
select nome as "Produto", preco as "Preço" from produto where preco > 100.00;
select nome as "Produto", preco as "Preço" from produto where preco > 50;
select nome as "Produto", preco as "Preço" from produto where preco < 30;

#Cidade das clientes 
select cidade, COUNT(*)FROM clientes GROUP BY cidade; 

#Função das colaboradores
select especializacao, COUNT(*)FROM funcionarios GROUP BY especializacao; 