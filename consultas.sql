CREATE TABLE cliente (
rut varchar(10) PRIMARY KEY,
nombre varchar(20),
edad smallint
);

INSERT INTO cliente (rut, nombre, edad)
VALUES
('12122122-2', 'Pepa', 33),
('13133133-3', 'Diego', 21),
('13675924-7', 'Mario', 85),
('14144251-1', 'Paula', 35),
('16555444-1', 'Muriela', 22),
('18188188-8', 'Pato', 44);

-- R1: Todos los clientes con rut 13133133-3

SELECT * FROM cliente
WHERE rut = '13133133-3';

-- R2: Todos los clientes mayores de 25 años

SELECT * FROM cliente
WHERE edad > 25;

-- R3: Todos los clientes que no se llamen Mario

SELECT * FROM cliente
WHERE nombre <> 'Mario';

-- R4: Todos los clientes con rut empezado en 13

SELECT * FROM cliente
WHERE rut LIKE '13%';

-- R5: Todos los clientes con nombre finalizado en a

SELECT * FROM cliente
WHERE nombre LIKE '%a';

-- R6: Todos los clientes con nombre empezado en P y edad mayor a 34

SELECT * FROM cliente
WHERE nombre LIKE 'P%' AND edad > 34;

-- R7: Todos los clientes con rut empezado en 1, nombre no empezado en M y edad menor a 40

SELECT * FROM cliente
WHERE rut LIKE '1%'
AND nombre NOT LIKE 'M%'
AND edad < 40;

-- R8: Todos los clientes con rut empezado en 13 o terminado en 1,
-- con nombres Diego, Mario, Pato, Pepa y edad entre 20 y 80

SELECT * FROM cliente
WHERE (rut LIKE '13%' OR rut LIKE '%1')
AND nombre IN ('Diego', 'Mario', 'Pato', 'Pepa')
AND edad BETWEEN 20 AND 80;