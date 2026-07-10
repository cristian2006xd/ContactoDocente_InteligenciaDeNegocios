CREATE DATABASE IF NOT EXISTS cine_operaciones;
USE cine_operaciones;

SET SESSION cte_max_recursion_depth = 3200;
SET SESSION group_concat_max_len = 1000000;

DROP TABLE IF EXISTS inventario_insumos;
DROP TABLE IF EXISTS incidencias_operativas;
DROP TABLE IF EXISTS asistencia_espectadores;
DROP TABLE IF EXISTS funciones;
DROP TABLE IF EXISTS empleados_operaciones;
DROP TABLE IF EXISTS peliculas;
DROP TABLE IF EXISTS salas;

CREATE TABLE salas (
    id_sala INT AUTO_INCREMENT PRIMARY KEY,
    codigo_sala VARCHAR(20) NOT NULL,
    nombre_sucursal VARCHAR(80) NOT NULL,
    ciudad_sucursal VARCHAR(50) NOT NULL,
    tipo_pantalla VARCHAR(20) NOT NULL,
    capacidad_butacas INT NOT NULL,
    fecha_apertura DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE peliculas (
    id_pelicula INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    genero VARCHAR(40) NOT NULL,
    duracion_minutos INT NOT NULL,
    clasificacion VARCHAR(5) NOT NULL,
    idioma_original VARCHAR(30) NOT NULL,
    formato_proyeccion VARCHAR(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE empleados_operaciones (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombres_completos VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    ciudad_sucursal VARCHAR(50) NOT NULL,
    turno VARCHAR(20) NOT NULL,
    fecha_ingreso DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE funciones (
    id_funcion INT AUTO_INCREMENT PRIMARY KEY,
    id_pelicula INT NOT NULL,
    id_sala INT NOT NULL,
    fecha_funcion DATE NOT NULL,
    hora_funcion TIME NOT NULL,
    estado_funcion VARCHAR(20) NOT NULL,
    CONSTRAINT fk_funciones_pelicula FOREIGN KEY (id_pelicula) REFERENCES peliculas(id_pelicula),
    CONSTRAINT fk_funciones_sala FOREIGN KEY (id_sala) REFERENCES salas(id_sala)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE asistencia_espectadores (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_funcion INT NOT NULL,
    cantidad_espectadores INT NOT NULL,
    metodo_conteo VARCHAR(30) NOT NULL,
    fecha_registro DATE NOT NULL,
    CONSTRAINT fk_asistencia_funcion FOREIGN KEY (id_funcion) REFERENCES funciones(id_funcion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE incidencias_operativas (
    id_incidencia INT AUTO_INCREMENT PRIMARY KEY,
    id_sala INT NOT NULL,
    ciudad_sucursal VARCHAR(50) NOT NULL,
    nivel_gravedad VARCHAR(20) NOT NULL,
    tipo_incidencia VARCHAR(60) NOT NULL,
    descripcion VARCHAR(200) NOT NULL,
    fecha_incidencia DATE NOT NULL,
    CONSTRAINT fk_incidencias_sala FOREIGN KEY (id_sala) REFERENCES salas(id_sala)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE inventario_insumos (
    id_insumo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_insumo VARCHAR(60) NOT NULL,
    ciudad_sucursal VARCHAR(50) NOT NULL,
    stock_actual INT NOT NULL,
    unidad_medida VARCHAR(20) NOT NULL,
    fecha_registro DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO salas (codigo_sala, nombre_sucursal, ciudad_sucursal, tipo_pantalla, capacidad_butacas, fecha_apertura)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    CONCAT('SALA-', LPAD(n, 5, '0')),
    CONCAT('Cine ',
        ELT(FLOOR(1 + RAND()*12), 'QUITO','quito','Quito ','GUAYAQUIL','guayaquil ','Guayaquil','CUENCA','cuenca ','Cuenca ','AMBATO','Ambato','ambato'),
        ' ',
        ELT(FLOOR(1 + RAND()*8), 'Norte','Sur','Centro','Mall del Sol','Quicentro','El Condado','San Luis','Recreo')
    ),
    ELT(FLOOR(1 + RAND()*12), 'QUITO','quito','Quito ','GUAYAQUIL','guayaquil ','Guayaquil','CUENCA','cuenca ','Cuenca ','AMBATO','Ambato','ambato'),
    ELT(FLOOR(1 + RAND()*4), '2D','3D','4DX','IMAX'),
    FLOOR(80 + RAND()*220),
    DATE_ADD('2008-01-01', INTERVAL FLOOR(RAND()*5800) DAY)
FROM seq
ORDER BY n;

INSERT INTO peliculas (titulo, genero, duracion_minutos, clasificacion, idioma_original, formato_proyeccion)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    CONCAT(
        ELT(FLOOR(1 + RAND()*15), 'La Sombra','El Último','Venganza','Destino','Fuego','Corazón','Silencio','Tormenta','Leyenda','Origen','Frontera','Ilusión','Batalla','Espejo','Renacer'),
        ' ',
        ELT(FLOOR(1 + RAND()*15), 'Eterno','Escarlata','Oculto','del Norte','Infinito','Perdido','Salvaje','Nocturno','Final','Prohibido','de Cristal','Interior','Ancestral','Digital','del Tiempo')
    ),
    ELT(FLOOR(1 + RAND()*10), 'Acción','Comedia','Drama','Terror','Ciencia Ficción','Animación','Suspenso','Romance','Documental','Familiar'),
    FLOOR(75 + RAND()*80),
    ELT(FLOOR(1 + RAND()*3), 'ATP','B','C'),
    ELT(FLOOR(1 + RAND()*4), 'Español','Inglés','Coreano','Francés'),
    ELT(FLOOR(1 + RAND()*4), '2D','3D','4DX','IMAX')
FROM seq
ORDER BY n;

INSERT INTO empleados_operaciones (nombres_completos, cargo, ciudad_sucursal, turno, fecha_ingreso)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    CASE
        WHEN n = 1 THEN 'Paul Antamba'
        WHEN n = 2 THEN 'Oliver Velasque'
        ELSE CONCAT(
            ELT(FLOOR(1 + RAND()*15), 'María','José','Andrea','Carlos','Lucía','Fernando','Gabriela','Diego','Paola','Iván','Katherine','Xavier','Daniela','Marco','Verónica'),
            ' ',
            ELT(FLOOR(1 + RAND()*15), 'Chuquimarca','Guamán','Toapanta','Salazar','Cevallos','Yépez','Andrango','Quishpe','Cárdenas','Vargas','Tipán','Moreta','Zambrano','Baldeón','Rea')
        )
    END,
    ELT(FLOOR(1 + RAND()*5), 'Proyeccionista','Acomodador','Personal de Limpieza','Técnico de Sonido','Supervisor de Sala'),
    ELT(FLOOR(1 + RAND()*12), 'QUITO','quito','Quito ','GUAYAQUIL','guayaquil ','Guayaquil','CUENCA','cuenca ','Cuenca ','AMBATO','Ambato','ambato'),
    ELT(FLOOR(1 + RAND()*3), 'Mañana','Tarde','Noche'),
    DATE_ADD('2015-01-01', INTERVAL FLOOR(RAND()*4200) DAY)
FROM seq
ORDER BY n;

INSERT INTO funciones (id_pelicula, id_sala, fecha_funcion, hora_funcion, estado_funcion)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    FLOOR(1 + RAND()*3000),
    FLOOR(1 + RAND()*3000),
    DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND()*1096) DAY),
    SEC_TO_TIME(FLOOR(36000 + RAND()*36000)),
    ELT(FLOOR(1 + RAND()*4), 'Programada','Finalizada','Cancelada','Reprogramada')
FROM seq
ORDER BY n;

INSERT INTO asistencia_espectadores (id_funcion, cantidad_espectadores, metodo_conteo, fecha_registro)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    FLOOR(1 + RAND()*3000),
    CASE
        WHEN RAND() < 0.04 THEN -FLOOR(1 + RAND()*10)
        WHEN RAND() < 0.08 THEN 0
        WHEN RAND() < 0.12 THEN FLOOR(3000 + RAND()*3000)
        ELSE FLOOR(10 + RAND()*290)
    END,
    ELT(FLOOR(1 + RAND()*3), 'Conteo Manual','Sensor Puerta','Escaneo Boleto'),
    DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND()*1096) DAY)
FROM seq
ORDER BY n;

INSERT INTO incidencias_operativas (id_sala, ciudad_sucursal, nivel_gravedad, tipo_incidencia, descripcion, fecha_incidencia)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    FLOOR(1 + RAND()*3000),
    ELT(FLOOR(1 + RAND()*12), 'QUITO','quito','Quito ','GUAYAQUIL','guayaquil ','Guayaquil','CUENCA','cuenca ','Cuenca ','AMBATO','Ambato','ambato'),
    ELT(FLOOR(1 + RAND()*9), 'Alto','ALTO','alto ','Medio','MEDIO','medio ','Bajo','BAJO','bajo '),
    ELT(FLOOR(1 + RAND()*6), 'Falla Proyector','Aire Acondicionado Dañado','Butaca Rota','Falla Sonido','Fuga de Agua','Pantalla Dañada'),
    ELT(FLOOR(1 + RAND()*8), 'Se reporta daño menor sin afectar función','Incidente requiere mantenimiento urgente','Fuga detectada durante limpieza','Cliente reportó falla en butaca','Proyector presenta parpadeo intermitente','Aire acondicionado fuera de servicio','Pantalla con manchas visibles','Sonido con interferencia constante'),
    DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND()*1096) DAY)
FROM seq
ORDER BY n;

INSERT INTO inventario_insumos (nombre_insumo, ciudad_sucursal, stock_actual, unidad_medida, fecha_registro)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
    ELT(FLOOR(1 + RAND()*4), 'Cajas Canguil Gigante','Bandejas Nachos','Empaques Hot Dog','Vasos Bebida Mediana'),
    CASE MOD(n, 6)
        WHEN 0 THEN 'QUITO NORTE'
        WHEN 1 THEN 'GUAYAQUIL SUR'
        WHEN 2 THEN 'quito norte '
        WHEN 3 THEN 'Cuenca Centro'
        WHEN 4 THEN 'AMBATO'
        ELSE 'Guayaquil Sur'
    END,
    CASE MOD(n, 6)
        WHEN 0 THEN FLOOR(RAND()*5)
        WHEN 1 THEN FLOOR(8000 + RAND()*7000)
        WHEN 2 THEN FLOOR(RAND()*5)
        WHEN 3 THEN FLOOR(50 + RAND()*300)
        WHEN 4 THEN FLOOR(8000 + RAND()*7000)
        ELSE FLOOR(RAND()*5)
    END,
    ELT(FLOOR(1 + RAND()*3), 'Unidades','Cajas','Paquetes'),
    DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND()*1096) DAY)
FROM seq
ORDER BY n;
