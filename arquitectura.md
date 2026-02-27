# Arquitectura de Base de Datos - Alke Wallet

## 1. Descripción General

El sistema **Alke Wallet** utiliza una arquitectura de base de datos relacional (RDBMS) diseñada para garantizar la integridad de los datos (ACID) y la escalabilidad del sistema financiero.

## 3. Modelo Entidad-Relación (Conceptual)

```mermaid
erDiagram
    USUARIO ||--o{ TRANSACCION : envia
    USUARIO ||--o{ TRANSACCION : recibe
    MONEDA ||--o{ TRANSACCION : usa

    USUARIO {
        int user_id PK
        string nombre
        string correo_electronico
        string contrasena
        decimal saldo
        timestamp fecha_creacion
    }

    MONEDA {
        int currency_id PK
        string currency_name
        string currency_symbol
    }

    TRANSACCION {
        int transaction_id PK
        int sender_user_id FK
        int receiver_user_id FK
        decimal importe
        int currency_id FK
        timestamp transaction_date
    }
```

## 4. Decisiones de Diseño e Integridad (ACID)
1. **Atenticidad (Atomicidad):** Se utilizan bloques `START TRANSACTION` y `COMMIT` para asegurar que las transferencias (descuento en remitente e incremento en receptor) se realicen como una unidad indivisible.

2. **Consistencia:** Las reglas de integridad referencial aseguran que no existan transacciones sin usuarios válidos o monedas inexistentes.

3. **Aislamiento:** El motor **InnoDB** garantiza que las operaciones concurrentes no interfieran entre sí.

4. **Durabilidad:** Una vez confirmado el `COMMIT`, los cambios son persistentes en el disco.

5. **Precisión Financiera:** Uso de `DECIMAL(15,2)` para evitar errores de coma flotante.

## 5. Normalización
El esquema cumple con la **Tercera Forma Normal (3FN)**:
- **1FN:** Todos los atributos son atómicos y existe una PK.
- **2FN:** No hay dependencias parciales (todos los campos dependen de la PK completa).
- **3FN:** No hay dependencias transitivas (ningún campo no-clave depende de otro campo no-clave).

## 6. Secuencia de Implementación
1. Creación de Schema `AlkeWallet`.

2. Definición de tablas maestras (`Moneda`, `Usuario`).

3. **Evolución:** Uso de `ALTER TABLE` para auditoría (`fecha_creacion`).

4. Definición de tabla transaccional (`Transaccion`) con índices compuestos.

5. Carga de datos base (Seeding).

6. Creación de Vistas y Procedimientos de verificación.
