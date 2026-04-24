drop table if exists resultados;
drop table if exists questoes;
drop table if exists formularios;

create table formularios (
  id serial primary key,
  titulo varchar(255) not null
);

create table questoes (
  id serial primary key,
  formulario_id int references formularios(id) on delete cascade,
  pergunta text not null,
  alternativa_a text not null,
  alternativa_b text not null,
  alternativa_c text not null,
  alternativa_d text not null,
  correta char(1) not null,
  peso int not null
);

create table resultados (
  id serial primary key,
  formulario_id int references formularios(id) on delete cascade,
  nome varchar(255) not null,
  respostas jsonb not null,
  nota int not null,
  criado_em timestamp default current_timestamp
);

insert into formularios (titulo)
values ('Quiz do Filho');

insert into questoes (
  formulario_id, pergunta,
  alternativa_a, alternativa_b, alternativa_c, alternativa_d,
  correta, peso
) values
(1, 'Qual o tamanho do meu pé?', '40', '42', '44', '46', 'C', 10),
(1, 'Qual é minha idade?', '15', '16', '17', '18', 'B', 10),
(1, 'Qual é minha cor favorita?', 'Azul', 'Vermelho', 'Roxo', 'Preto', 'C', 10),
(1, 'Qual é a cor dos meus olhos?', 'Azul', 'Verde', 'Castanho', 'Castanho esverdeado', 'D', 10),
(1, 'Qual é minha altura?', '1,75', '1,80', '1,86', '1,90', 'C', 10);