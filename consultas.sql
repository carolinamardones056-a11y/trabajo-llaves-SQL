CREATE TABLE actividad.Clientes ( 
id_cliente INT PRIMARY KEY, 
nombre VARCHAR(100) NOT NULL, 
edad INT CHECK (edad BETWEEN 18 AND 85) NOT NULL 
);
CREATE TABLE actividad.Cuentas ( 
id_cuenta INT PRIMARY KEY, 
id_cliente INT NOT NULL, 
saldo NUMERIC(10, 2) CHECK (saldo BETWEEN -5000.00 AND 
100000.00) NOT NULL, 
CONSTRAINT fk_cliente 
FOREIGN KEY (id_cliente) 
REFERENCES actividad.Clientes(id_cliente) 
ON DELETE CASCADE
ON UPDATE CASCADE
);--creacion de tablas

CREATE SEQUENCE seq_cliente_id START WITH 1 INCREMENT BY 1; 
CREATE SEQUENCE seq_cuenta_id START WITH 1 INCREMENT BY 1;--secuencias

INSERT INTO actividad.Clientes (id_cliente, nombre, edad) VALUES (1, 'Ana 
García', 78); 
INSERT INTO actividad.Clientes (id_cliente, nombre, edad) VALUES (2, 'Luis 
Pérez', 25); 
INSERT INTO actividad.Clientes (id_cliente, nombre, edad) VALUES (3, 'Maria 
Soto', 40); 
INSERT INTO actividad.Clientes (id_cliente, nombre, edad) VALUES (4, 'Carlos 
Ruiz', 80); 
INSERT INTO actividad.Clientes (id_cliente, nombre, edad) VALUES (5, 'Elena 
Torres', 32); -- Insertar clientes

INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (101, 1, 
50000.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (102, 1, -1200.50); -- Saldo Negativo 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (103, 1, 
100.00);
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (201, 2, 
850.75); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (202, 2, -500.00);  -- Saldo Negativo -- Cuentas para Cliente 3 (Maria): 4 cuentas 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (301, 3, 
15000.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (302, 3, 
200.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (303, 3, -4999.99); -- Saldo Negativo 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (304, 3, 
75000.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (401, 4, 
1000.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (402, 4, 
2000.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (403, 4, 
3000.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (501, 5, 
50.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (502, 5, 
120.00); 
INSERT INTO actividad.Cuentas (id_cuenta, id_cliente, saldo) VALUES (503, 5, 
900.00); --insertar cuentas

UPDATE actividad.Cuentas 
SET saldo = saldo + 500.00 
WHERE id_cuenta = 402;--actualización

DELETE FROM actividad.Cuentas 
WHERE id_cuenta = 503;--eliminar

SELECT c.nombre, c.edad, cu.id_cuenta, cu.saldo
FROM actividad.clientes c
JOIN actividad.cuentas cu ON cu.id_cliente = c.id_cliente
WHERE c.edad = (SELECT MAX(edad) FROM actividad.Clientes)
ORDER BY c.nombre, cu.id_cuenta;--consulta 3

SELECT AVG(c.edad) AS promedio_edad
FROM actividad.clientes c
WHERE c.id_cliente IN (
  SELECT DISTINCT id_cliente
  FROM actividad.cuentas
  WHERE saldo < 0
);--consulta 4

SELECT c.nombre, COUNT(*) AS cantidad_cuentas
FROM actividad.clientes c
JOIN actividad.cuentas cu ON cu.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre
HAVING COUNT(*) > 1
ORDER BY cantidad_cuentas DESC, c.nombre;--consulta 5

SELECT c.nombre, SUM(cu.saldo) AS saldo_total
FROM actividad.clientes c
JOIN actividad.cuentas cu ON cu.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre
HAVING COUNT(*) > 1
ORDER BY saldo_total DESC;--consulta 6

SELECT c.nombre, SUM(cu.saldo) AS saldo_total
FROM actividad.clientes c
JOIN actividad.cuentas cu ON cu.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre
HAVING SUM(CASE WHEN cu.saldo < 0 THEN 1 ELSE 0 END) >= 1
ORDER BY c.nombre;--consulta 7


