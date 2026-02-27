/*
  Proyecto: Alke Wallet
  Módulo: Fundamentos de Bases de Datos Relacionales (M5)
  Autor: Nico (Enterprise Solutions Architect)
  Descripción: Script SQL para la creación y manipulación de la DB Alke Wallet.
*/

-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS AlkeWallet;
USE AlkeWallet;

-- 2. CREACIÓN DE ENTIDADES (DDL)

-- Tabla: Moneda
CREATE TABLE Moneda (
  currency_id INT AUTO_INCREMENT PRIMARY KEY,
  currency_name VARCHAR(50) NOT NULL,
  currency_symbol VARCHAR(10) NOT NULL
) ENGINE=InnoDB;

-- Tabla: Usuario
CREATE TABLE Usuario (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo_electronico VARCHAR(100) NOT NULL UNIQUE,
  contrasena VARCHAR(255) NOT NULL,
  saldo DECIMAL(15, 2) DEFAULT 0.00
) ENGINE=InnoDB;

-- Tarea Plus 4: Modificar la tabla usuario para añadir la fecha de creación usando ALTER TABLE.
ALTER TABLE Usuario ADD COLUMN fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Tabla: Transaccion
CREATE TABLE Transaccion (
  transaction_id INT AUTO_INCREMENT PRIMARY KEY,
  sender_user_id INT NOT NULL,
  receiver_user_id INT NOT NULL,
  importe DECIMAL(15, 2) NOT NULL,
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  currency_id INT NOT NULL,
  FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id) ON DELETE CASCADE,
  FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id) ON DELETE CASCADE,
  FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
) ENGINE=InnoDB;

-- Tarea 4.4: Añadir índices compuestos para optimizar búsquedas (Ej: por remitente y fecha).
CREATE INDEX idx_sender_date ON Transaccion(sender_user_id, transaction_date);

-- 3. INSERCIÓN DE DATOS DE PRUEBA (DML)

-- Insertar Monedas
INSERT INTO Moneda (currency_name, currency_symbol) VALUES 
('Peso Chileno', 'CLP'),
('Dólar Estadounidense', 'USD'),
('Euro', 'EUR');

-- Insertar Usuarios
INSERT INTO Usuario (nombre, correo_electronico, contrasena, saldo) VALUES 
('Nico Architect', 'nico.diaz.pendola@gmail.com', 'hashed_pass_123', 500000.00),
('Juan Perez', 'juan.perez@example.com', 'hashed_pass_456', 50000.00),
('Maria Garcia', 'maria.garcia@example.com', 'hashed_pass_789', 75000.00);

-- Insertar Transacciones
INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id) VALUES 
(1, 2, 1000.00, 1),
(2, 3, 500.00, 1),
(1, 3, 200.00, 2),
(3, 1, 100.00, 1),
(2, 1, 300.00, 3);

-- 4. CONSULTAS Y MANIPULACIÓN (Requerimientos)

-- A. Obtener el nombre de la moneda elegida por un usuario específico (ID: 1)
SELECT DISTINCT m.currency_name 
FROM Moneda m
JOIN Transaccion t ON m.currency_id = t.currency_id
WHERE t.sender_user_id = 1 OR t.receiver_user_id = 1;

-- B. Ver todas las transacciones registradas
SELECT * FROM Transaccion;

-- C. Transacciones de un usuario específico (ID: 1)
SELECT * FROM Transaccion 
WHERE sender_user_id = 1 OR receiver_user_id = 1;

-- D. Modificar correo de un usuario (ID: 2)
UPDATE Usuario 
SET correo_electronico = 'juan.nuevo_email@example.com' 
WHERE user_id = 2;

-- E. Eliminar una transacción específica (ID: 5)
DELETE FROM Transaccion 
WHERE transaction_id = 5;

-- 5. AVANZADO (Paso a Paso)

-- Tarea 2.4: Sub-consulta para obtener el total de transacciones por usuario
SELECT u.nombre, 
       (SELECT COUNT(*) FROM Transaccion t WHERE t.sender_user_id = u.user_id) as envios,
       (SELECT COUNT(*) FROM Transaccion t WHERE t.receiver_user_id = u.user_id) as recepciones
FROM Usuario u;

-- Tarea Plus 2: Vista top-5 usuarios con mayor saldo
CREATE VIEW VistaTop5Balances AS
SELECT nombre, saldo 
FROM Usuario 
ORDER BY saldo DESC 
LIMIT 5;

-- Tarea 3.3: Implementar transacción controlada (Transferencia de fondos)
START TRANSACTION;
  -- Usuario 1 envía 1000 a Usuario 2
  UPDATE Usuario SET saldo = saldo - 1000 WHERE user_id = 1;
  UPDATE Usuario SET saldo = saldo + 1000 WHERE user_id = 2;
  INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id) VALUES (1, 2, 1000, 1);
COMMIT;

-- Tarea 3.4: Simular error de integridad y ROLLBACK
START TRANSACTION;
  -- Intento de insertar transacción con usuario inexistente (causará error)
  -- Nota: En scripts sencillos de MySQL, un error de FK detendrá la ejecución si no hay un handler.
  -- INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id) VALUES (999, 1, 500, 1);
ROLLBACK; -- Revertimos para asegurar estado limpio.

-- Tarea Plus 3: Script que cargue 50 transacciones aleatorias
DELIMITER //
CREATE PROCEDURE SeedRandomTransactions()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 50 DO
    INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id)
    VALUES (
      FLOOR(1 + RAND() * 3), -- Usuario Aleatorio (1-3)
      FLOOR(1 + RAND() * 3), -- Usuario Aleatorio (1-3)
      ROUND(RAND() * 1000, 2), -- Importe Aleatorio
      FLOOR(1 + RAND() * 3)  -- Moneda Aleatoria (1-3)
    );
    SET i = i + 1;
  END WHILE;
END //
DELIMITER ;

CALL SeedRandomTransactions();
DROP PROCEDURE SeedRandomTransactions;

-- 6. VERIFICACIÓN FINAL
SELECT * FROM Usuario;
SELECT * FROM VistaTop5Balances;
SELECT * FROM Transaccion;
