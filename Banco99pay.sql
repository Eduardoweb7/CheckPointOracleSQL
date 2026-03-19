create table tipo_personagem (
    id_tipo number(3),
    descricao_tipo varchar2(20)
);

create table personagem (
    id_personagem number(4),
    nome varchar2(40),
    altura number(4,2),
    id_tipo number(3)
);

create table poder (
    id_poder number(4),
    titulo_poder varchar2(40),
    dano number(4)
);

create table personagem_poder (
    id_personagem number(4),
    id_poder number(4)
);

alter table tipo_personagem
    add constraint tipo_personagem_pk primary key (id_tipo);

alter table tipo_personagem
    modify descricao_tipo varchar2(20) not null;

alter table personagem
    add constraint personagem_pk primary key (id_personagem);

alter table personagem
    modify nome varchar2(40) not null;

alter table personagem
    modify altura number(4,2) not null;

alter table personagem
    modify id_tipo number(3) not null;

alter table personagem
    add constraint personagem_tipo_fk
    foreign key (id_tipo)
    references tipo_personagem(id_tipo);

alter table poder
    add constraint poder_pk primary key (id_poder);

alter table poder
    modify titulo_poder varchar2(40) not null;

alter table poder
    modify dano number(4) not null;

alter table personagem_poder
    modify id_personagem number(4) not null;

alter table personagem_poder
    modify id_poder number(4) not null;

alter table personagem_poder
    add constraint personagem_poder_pk
    primary key (id_personagem, id_poder);

alter table personagem_poder
    add constraint pp_personagem_fk
    foreign key (id_personagem)
    references personagem(id_personagem);

alter table personagem_poder
    add constraint pp_poder_fk
    foreign key (id_poder)
    references poder(id_poder);

insert into tipo_personagem values (1, 'Heroi');
insert into tipo_personagem values (2, 'Vilao');

insert into personagem values (1, 'Superman', 1.90, 1);
insert into personagem values (2, 'Batman', 1.88, 1);
insert into personagem values (3, 'Coringa', 1.80, 2);

insert into poder values (1, 'Forca', 80);
insert into poder values (2, 'Voo', 70);
insert into poder values (3, 'Inteligencia', 60);

insert into personagem_poder values (1, 1);
insert into personagem_poder values (1, 2);

insert into personagem_poder values (2, 1);
insert into personagem_poder values (2, 3);

insert into personagem_poder values (3, 1);

update personagem
set id_tipo = 2
where id_personagem = 2;

update poder
set dano = dano + 10;

update personagem
set nome = 'Batman Negro'
where id_personagem = 2;

insert into personagem values (4, 'Anti-Heroi', 1.85, 1);

insert into personagem_poder values (4, 1);
insert into personagem_poder values (4, 3);

commit;