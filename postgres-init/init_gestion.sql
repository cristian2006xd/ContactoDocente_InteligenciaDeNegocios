DROP TABLE IF EXISTS tiempos_espera_taquilla;
DROP TABLE IF EXISTS encuestas_satisfaccion;
DROP TABLE IF EXISTS metas_asistencia;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS segmentos_clientes;
DROP TABLE IF EXISTS sucursales;
DROP TABLE IF EXISTS zonas;

CREATE TABLE zonas (
    id_zona SERIAL PRIMARY KEY,
    nombre_zona VARCHAR(60) NOT NULL,
    region VARCHAR(30) NOT NULL
);

CREATE TABLE sucursales (
    id_sucursal SERIAL PRIMARY KEY,
    id_zona INT NOT NULL REFERENCES zonas(id_zona),
    nombre_sucursal VARCHAR(60) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    direccion VARCHAR(120) NOT NULL
);

CREATE TABLE segmentos_clientes (
    id_segmento SERIAL PRIMARY KEY,
    nombre_segmento VARCHAR(60) NOT NULL,
    descripcion_habito VARCHAR(150) NOT NULL
);

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombres_completos VARCHAR(100) NOT NULL,
    documento_identidad VARCHAR(30),
    id_segmento INT NOT NULL REFERENCES segmentos_clientes(id_segmento),
    ciudad VARCHAR(50) NOT NULL
);

CREATE TABLE metas_asistencia (
    id_meta SERIAL PRIMARY KEY,
    id_sucursal INT NOT NULL REFERENCES sucursales(id_sucursal),
    anio INT NOT NULL,
    mes INT NOT NULL,
    meta_espectadores_mensual INT NOT NULL
);

CREATE TABLE encuestas_satisfaccion (
    id_encuesta SERIAL PRIMARY KEY,
    id_sucursal INT NOT NULL REFERENCES sucursales(id_sucursal),
    fecha_encuesta DATE NOT NULL,
    puntuacion VARCHAR(40),
    comentario VARCHAR(200) NOT NULL
);

CREATE TABLE tiempos_espera_taquilla (
    id_registro SERIAL PRIMARY KEY,
    id_sucursal INT NOT NULL REFERENCES sucursales(id_sucursal),
    fecha_registro DATE NOT NULL,
    minutos_espera INT NOT NULL,
    hora_pico VARCHAR(20) NOT NULL
);

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO zonas (nombre_zona, region)
SELECT
    (ARRAY['Sierra Norte','Sierra Centro','Sierra Sur','Costa Norte','Costa Sur','Oriente','Insular'])[1 + floor(random()*7)::int]
        || ' Zona ' || n,
    (ARRAY['Sierra','Costa','Oriente','Insular'])[1 + floor(random()*4)::int]
FROM seq;

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO sucursales (id_zona, nombre_sucursal, ciudad, direccion)
SELECT
    1 + floor(random()*3000)::int,
    CASE floor(random()*20)::int
        WHEN 0 THEN 'CINE NORTE'
        WHEN 1 THEN 'Cine Norte'
        WHEN 2 THEN 'NORTE'
        WHEN 3 THEN 'NORTE '
        WHEN 4 THEN 'CINE SUR'
        WHEN 5 THEN 'Cine Sur'
        WHEN 6 THEN 'SUR'
        WHEN 7 THEN 'SUR '
        WHEN 8 THEN 'CINE CENTRO'
        WHEN 9 THEN 'Cine Centro'
        WHEN 10 THEN 'CENTRO'
        WHEN 11 THEN 'CENTRO '
        WHEN 12 THEN 'CINE MALL DEL SOL'
        WHEN 13 THEN 'Cine Mall Del Sol'
        WHEN 14 THEN 'MALL DEL SOL'
        WHEN 15 THEN 'MALL DEL SOL '
        WHEN 16 THEN 'CINE RECREO'
        WHEN 17 THEN 'Cine Recreo'
        WHEN 18 THEN 'RECREO'
        ELSE 'RECREO '
    END,
    (ARRAY['QUITO','quito','Quito ','GUAYAQUIL','guayaquil ','Guayaquil','CUENCA','cuenca ','AMBATO'])[1 + floor(random()*9)::int],
    'Av. ' || (ARRAY['Amazonas','De los Shyris','Naciones Unidas','9 de Octubre','Kennedy','De las Américas','Rio Amazonas','Occidental'])[1 + floor(random()*8)::int] || ' N' || (100 + floor(random()*900)::int)
FROM seq;

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO segmentos_clientes (nombre_segmento, descripcion_habito)
SELECT
    (ARRAY['Frecuente','Frecuente ','Ocasional','Familiar Fin de Semana','Universitario Nocturno','Adulto Mayor Matutino','Fanático Maratón','Amante Cine Independiente','Espectador Feriados','Grupo Corporativo','Cinéfilo Premiere','Familia Numerosa','Pareja Joven','Explorador Streaming','Visitante Turista'])[1 + floor(random()*15)::int],
    (ARRAY['Asiste principalmente los fines de semana','Prefiere funciones nocturnas entre semana','Consume mayormente producciones independientes','Asiste en grupos familiares numerosos','Prioriza estrenos en formato IMAX','Frecuenta funciones matutinas de bajo costo social','Combina cine con actividades de centro comercial','Asiste de forma esporádica en feriados','Sigue sagas y maratones temáticos','Explora simultáneamente plataformas de streaming'])[1 + floor(random()*10)::int]
FROM seq;

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO clientes (nombres_completos, documento_identidad, id_segmento, ciudad)
SELECT
    (ARRAY['María','José','Andrea','Carlos','Lucía','Fernando','Gabriela','Diego','Paola','Iván','Katherine','Xavier','Daniela','Marco','Verónica'])[1 + floor(random()*15)::int]
        || ' ' ||
    (ARRAY['Chuquimarca','Guamán','Toapanta','Salazar','Cevallos','Yépez','Andrango','Quishpe','Cárdenas','Vargas','Tipán','Moreta','Zambrano','Baldeón','Rea'])[1 + floor(random()*15)::int],
    CASE MOD(n, 6)
        WHEN 0 THEN doc.base_doc
        WHEN 1 THEN doc.base_doc || '-' || (MOD(n,9))::text
        WHEN 2 THEN ' ' || doc.base_doc || ' '
        WHEN 3 THEN NULL
        WHEN 4 THEN '999999999X'
        ELSE doc.base_doc
    END,
    1 + floor(random()*3000)::int,
    (ARRAY['QUITO','quito','Quito ','GUAYAQUIL','guayaquil ','Guayaquil','CUENCA','cuenca ','AMBATO'])[1 + floor(random()*9)::int]
FROM seq
CROSS JOIN LATERAL (
    SELECT LPAD((1700000000 + MOD(n, 1500))::text, 10, '0') AS base_doc
) doc;

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO metas_asistencia (id_sucursal, anio, mes, meta_espectadores_mensual)
SELECT
    1 + floor(random()*3000)::int,
    2024 + floor(random()*3)::int,
    1 + floor(random()*12)::int,
    15000 + floor(random()*45000)::int
FROM seq;

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO encuestas_satisfaccion (id_sucursal, fecha_encuesta, puntuacion, comentario)
SELECT
    1 + floor(random()*3000)::int,
    (DATE '2024-01-01' + floor(random()*1096)::int),
    (ARRAY['1','2','3','4','5','0','9','15','Pésimo','Excelente','Regular','Mucho frío en la sala'])[1 + floor(random()*12)::int],
    (ARRAY['Buena atención del personal','Sala con temperatura incómoda','Excelente calidad de imagen y sonido','Fila muy larga en taquilla','Butacas en mal estado','Todo en orden, volveré pronto','Falta señalización dentro del complejo','Publicidad excesiva antes de la función'])[1 + floor(random()*8)::int]
FROM seq;

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 3000
)
INSERT INTO tiempos_espera_taquilla (id_sucursal, fecha_registro, minutos_espera, hora_pico)
SELECT
    1 + floor(random()*3000)::int,
    (DATE '2024-01-01' + floor(random()*1096)::int),
    1 + floor(random()*45)::int,
    (ARRAY['Mañana','Mediodía','Tarde','Noche'])[1 + floor(random()*4)::int]
FROM seq;
