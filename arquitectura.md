# Arquitectura Técnica - Alke Wallet (Módulo 5)

## Descripción General

Alke Wallet es una aplicación de billetera virtual diseñada para permitir a los usuarios gestionar fondos, realizar transacciones y visualizar historiales de movimientos. En esta fase (Módulo 5), el enfoque principal es la migración de la persistencia de datos desde el lado del cliente (localStorage) hacia un sistema de gestión de bases de datos relacionales (RDBMS) para garantizar la integridad, consistencia y escalabilidad de la información.

## Stack Tecnológico

- **Base de Datos:** SQL (PostgreSQL/MySQL 8).
- **Frontend Legacy (Módulo #2):** HTML5, CSS3 (Bootstrap 5), JavaScript ES6+ (jQuery).
- **Lógica de Persistencia:** SQL (DDL para estructura, DML para manipulación).
- **Principios:** ACID (Atomicidad, Consistencia, Aislamiento, Durabilidad).

## Modelo de Datos (Relacional)

El sistema se basa en tres entidades fundamentales relacionadas:

1. **Usuario (`usuario`):** Entidad fuerte que almacena el perfil y saldo del cliente.
2. **Moneda (`moneda`):** Tabla de referencia para gestionar los tipos de divisas soportados.
3. **Transacción (`transaccion`):** Entidad que registra el flujo de fondos entre usuarios, con integridad referencial hacia `usuario`.

## Lógica de Implementación (Secuencia)

1. **Fase Conceptual:** Diseño del Diagrama Entidad-Relación (DER) y normalización a Tercera Forma Normal (3FN).
2. **Definición (DDL):** Creación de la base de datos `AlkeWallet` y tablas con restricciones de claves primarias y foráneas.
3. **Manipulación (DML):** Poblamiento de datos de prueba y ejecución de operaciones transaccionales.
4. **Consulta (DQL):** Generación de reportes, historiales y resúmenes financieros mediante JOINs y agregaciones.

## Gestión de UX/UI y Diseño Visual

Para garantizar que la aplicación mantenga el nivel "Premium" exigido, se aplican las siguientes fases visuales:

1. **Fase de Identidad Corporativa:**
   - Aplicación estricta de la paleta **Cyan-Blue Neon** (`#00FFFF`, `#0080FF`, `#020617`).
   - Integración de la **Marca de Agua Oficial** (Handshake digital) en fondos o secciones clave.
2. **Fase de Pulido Visual (Aesthetics):**
   - Implementación de **Glassmorphism** (fondos traslúcidos con desenfoque de fondo y bordes de 1px sutiles).
   - Uso de gradientes radiales y micro-animaciones en botones y tarjetas de saldo.
3. **Fase de Experiencia de Usuario (UX):**
   - **Feedback Inmediato:** Notificaciones visuales (toast/alerts) tras cada operación SQL (ej: "Depósito Exitoso").
   - **Jerarquía Visual:** Los saldos y transacciones críticas deben destacar mediante el uso de fuentes Poppins (Headings) e Inter (Body).

## Estándares de Calidad

- **Seguridad:** Validación de integridad referencial para evitar registros "huérfanos".
- **Naming:** Tablas y columnas en inglés (ej: `sender_user_id`), documentación en español.
- **Diseño:** Mantenimiento de la estética corporativa **Cyan-Blue Neon** con efectos de Glassmorphism en la capa visual.

---

*Documentación generada según estándares profesionales de Nico. Péndola (para su marca personal).*
