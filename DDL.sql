USE dev_lab_db;

CREATE schema academics

create table academics.students
(
    id int IDENTITY(1,1) PRIMARY KEY
    ,
    firstname nvarchar(100) not null 
    ,
    lastname nvarchar(100) not null
    ,
    idperson NVARCHAR(100) not null UNIQUE
    ,
    email nvarchar(100) not null UNIQUE
)

--- Modificar la estructura de la tabla agregando una nueva columna
alter table academics.students add age int null

-- Tabla de facultades

create table academics.schools
(
    id int identity(1,1) PRIMARY KEY
    ,
    name nvarchar(200) not null
    ,
    code nvarchar(20) not null UNIQUE
)

-- Tablas de carreras

create table academics.careers
(
    id int identity(1,1) PRIMARY KEY
    ,
    school_id int not null 
    ,
    name nvarchar(200) not null
    ,
    incorporated_year date null
)

alter table academics.careers
add constraint FK_Careers_schools
foreign key (school_id) references academics.schools(id)

-- Tabla de Estudiantes y Carreras 
create table academics.students_careers
(
    student_id int NOT null
    ,
    career_id int not null
    ,
    enrollment_date date null
)

-- Una forma de definir llaves primarias compuestas dentro de una tabla
alter table academics.students_careers
add constraint PK_SC PRIMARY KEY (student_id, career_id)


alter table academics.students_careers
add constraint FK_SC_S 
foreign key (student_id) references academics.students(id)

alter table academics.students_careers
add constraint FK_SC_C
foreign key (career_id) references academics.careers(id)
