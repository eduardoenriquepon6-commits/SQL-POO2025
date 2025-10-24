----Inserts for students----
----------------------------

--- Ejemplo de inserción exitosa
INSERT into academics.students
    (
    firstname
    , lastname
    , idperson
    , email
    )
values
    (
        'Uayeb'
    , 'Caballero'
    , '111'
    , 'uayeb.caballero@gmail.com'
)

INSERT into academics.students
    (
    firstname
    , lastname
    , idperson
    , email
    , age
    )
values
    (
        'Corina'
    , 'Caballero'
    , '113'
    , 'corina.caballero@gmail.com'
    , 18
)

--- Ejemplo de actualización exitosa
UPDATE academics.students
SET firstname = 'Uayeb', lastname = 'Rodriguez', email = 'uayeb.caballero@gmail.com', idperson = '111'
WHERE id = 4

--- Ejemplo para actualizar todos los registros
UPDATE academics.students
set age = 19

--- Actualizar el 'age' a 30, donde el lastname es igual a Caballero
UPDATE academics.students
set age = 36
where lastname = 'Caballero'

--- Ejemplo para eliminar un registro con id = 4
DELETE from academics.students
WHERE id = 4

----Inserts for schools----
----------------------------

Insert into academics.schools
    (
    [name]
    , [code]
    )
values
    (
        'Facultad de Ciencias Economicas'
    , 'CE'
),
    (
        'Facultad de Ingeniería'
    , 'FI'
),
    (
        'Facultad de Humanidades'
    , 'FH'
)

delete from academics.schools
where code = 'FI'

----Inserts for careers----
----------------------------

insert into academics.careers
    (
    school_id
    , [name]
    , incorporated_year
    )
values
    (
        111
    , 'Ingeniería en Sistemas'
    , '2002-01-01'
)

update academics.careers
set school_id = 2
where name = 'Ingeniería en Sistemas'

insert into academics.careers
    (
    school_id
    , [name]
    , incorporated_year
    )
values
    (
        2
    , 'Ingeniería Electrica'
    , '2002-01-01'
)

----Inserts for students_careers----
------------------------------------

delete from academics.students_careers
truncate table academics.students_careers

insert into academics.students_careers
values(1, 1, NULL)

insert into academics.student_careers
values(1, 3, '2024-01-15')

update academics.students_careers
set enrollment_date = '2024-02-01'
where student_id = 1 and career_id = 1


