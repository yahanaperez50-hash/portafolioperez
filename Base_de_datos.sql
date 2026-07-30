create database portafolio_shirleypr;
use portafolio_shirleypr;


CREATE TABLE `estadisticas` (
  `id` int NOT NULL,
  `icono` varchar(50) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `etiqueta` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `estadisticas` (`id`, `icono`, `numero`, `etiqueta`) VALUES
(1, 'fa-calendar-alt', '24', 'Semanas de Entrenamiento'),
(2, 'fa-project-diagram', '48+', 'Proyectos Completados'),
(3, 'fa-star', '100%', 'Magia Digital');



CREATE TABLE `habilidades` (
  `id` int NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `icono` varchar(50) DEFAULT NULL,
  `nivel` int DEFAULT '80',
  `categoria` enum('frontend','backend','database','design','tools') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `habilidades` (`id`, `nombre`, `icono`, `nivel`, `categoria`) VALUES
(1, 'HTML5', 'fa-html5', 95, 'frontend'),
(2, 'CSS3', 'fa-css3-alt', 90, 'frontend'),
(3, 'JavaScript', 'fa-js', 85, 'frontend'),
(4, 'React', 'fa-react', 80, 'frontend'),
(5, 'Tailwind', 'fa-wind', 75, 'design'),
(6, 'Figma', 'fa-figma', 85, 'design'),
(7, 'UI/UX', 'fa-pencil-ruler', 88, 'design'),
(8, 'Responsive', 'fa-mobile-alt', 90, 'design'),
(9, 'Python', 'fa-python', 70, 'backend'),
(10, 'PHP', 'fa-php', 65, 'backend'),
(11, 'Node.js', 'fa-node', 60, 'backend'),
(12, 'MySQL', 'fa-database', 75, 'database');



CREATE TABLE `info_personal` (
  `id` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `descripcion` text NOT NULL,
  `ubicacion` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `perfil` varchar(50) NOT NULL,
  `github` varchar(100) DEFAULT NULL,
  `linkedin` varchar(100) DEFAULT NULL,
  `instagram` varchar(100) DEFAULT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `info_personal` (`id`, `nombre`, `titulo`, `descripcion`, `ubicacion`, `email`, `perfil`, `github`, `linkedin`, `instagram`, `foto_perfil`) VALUES
(1, 'Shirley Perez Ramos', 'FullCode & Desarrolladora Web', 'No nací con poderes mágicos, pero descubrí que el código es mi varita mágica. Cada línea de código es un hechizo que transforma ideas en experiencias digitales extraordinarias. Mi misión: crear interfaces que encanten y conecten con las personas.', 'Perú', 'shirleypr@email.com', 'Frontend Developer', 'https://github.com/valeriam', 'https://linkedin.com/in/shirleypr', 'https://instagram.com/shirleypr.dev', NULL);



CREATE TABLE `mensajes` (
  `id` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `asunto` varchar(200) NOT NULL,
  `mensaje` text NOT NULL,
  `fecha_envio` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `leido` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



CREATE TABLE `proyectos` (
  `id` int NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `tecnologia` varchar(100) NOT NULL,
  `enlace` varchar(255) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `fecha_completado` date DEFAULT NULL,
  `semana` int NOT NULL,
  `activo` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `proyectos` (`id`, `titulo`, `descripcion`, `tecnologia`, `enlace`, `imagen`, `fecha_completado`, `semana`, `activo`) VALUES
(1, 'El Bosque Encantado', 'Página web interactiva con efectos de bosque animado usando CSS puro', 'HTML, CSS, JavaScript', '#proyecto1', NULL, '2024-01-15', 1, 1),
(2, 'Poción Mágica', 'Generador aleatorio de recetas de pociones con JavaScript', 'JavaScript, HTML, CSS', '#proyecto2', NULL, '2024-01-22', 2, 1),
(3, 'Cristales de Energía', 'Dashboard con animaciones de cristales usando SVG y CSS', 'CSS, SVG, JavaScript', '#proyecto3', NULL, '2024-01-29', 3, 1),
(4, 'Hechizo de Conversión', 'Convertidor de unidades con temática de alquimia', 'JavaScript, CSS', '#proyecto4', NULL, '2024-02-05', 4, 1),
(5, 'Grimorio Digital', 'CRUD de hechizos con almacenamiento local', 'HTML, CSS, JavaScript', '#proyecto5', NULL, '2024-02-12', 5, 1),
(6, 'Calcetines Mágicos', 'E-commerce de calcetines mágicos responsivo', 'HTML, CSS, Responsive Design', '#proyecto6', NULL, '2024-02-19', 6, 1),
(7, 'Adivinación Estelar', 'Aplicación de horóscopo con API', 'JavaScript, APIs, CSS', '#proyecto7', NULL, '2024-02-26', 7, 1),
(8, 'Portales Dimensionales', 'Animaciones de transición con CSS', 'CSS Animations, JavaScript', '#proyecto8', NULL, '2024-03-04', 8, 1),
(9, 'Espejo Mágico', 'App de clima interactiva con API', 'React, APIs, CSS', '#proyecto9', NULL, '2024-03-11', 9, 1),
(10, 'Jardín de Hadas', 'Galería de fotos con efectos mágicos', 'CSS, JavaScript, HTML', '#proyecto10', NULL, '2024-03-18', 10, 1);



CREATE TABLE `usuarios` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `rol` varchar(20) DEFAULT 'usuario',
  `creado` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;





-- ======================================================
-- TABLA: estudiantes
-- ======================================================
CREATE TABLE IF NOT EXISTS estudiantes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    nombre_completo VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(15),
    direccion TEXT,
    fecha_nacimiento DATE,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE
);

ALTER TABLE estudiantes ADD COLUMN dni VARCHAR(20) NOT NULL;
ALTER TABLE estudiantes ADD COLUMN apellidos VARCHAR(100) AFTER nombre_completo,
ADD COLUMN  nombres VARCHAR(100) AFTER apellidos,
ADD COLUMN  carrera VARCHAR(100) DEFAULT 'Diseño y Programación Web' AFTER nombres,
ADD COLUMN ciclo VARCHAR(20) DEFAULT '3° Ciclo' AFTER carrera;
select * from estudiantes;
-- ======================================================
-- TABLA: docentes
-- ======================================================
CREATE TABLE IF NOT EXISTS docentes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    nombre_completo VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(15),
    especialidad VARCHAR(100),
    fecha_contratacion DATE,
    activo BOOLEAN DEFAULT TRUE
);

ALTER TABLE docentes 
ADD COLUMN dni VARCHAR(20) AFTER codigo,
ADD COLUMN  apellidos VARCHAR(100) AFTER nombre_completo,
ADD COLUMN  nombres VARCHAR(100) AFTER apellidos,
ADD COLUMN  direccion TEXT AFTER telefono,
ADD COLUMN  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP AFTER fecha_contratacion;

INSERT INTO docentes (codigo, dni, nombre_completo, apellidos, nombres, especialidad, email, telefono) VALUES
('DOC001', '12345678', 'PÉREZ GÓMEZ, Juan Carlos', 'PÉREZ GÓMEZ', 'Juan Carlos', 'Matemáticas', 'juan.perez@iestp-cajas.edu.pe', '955555111'),
('DOC002', '87654321', 'GARCÍA LÓPEZ, María Elena', 'GARCÍA LÓPEZ', 'María Elena', 'Programación', 'maria.garcia@iestp-cajas.edu.pe', '955555222'),
('DOC003', '11122333', 'RUIZ DÍAZ, Carlos Alberto', 'RUIZ DÍAZ', 'Carlos Alberto', 'Física', 'carlos.ruiz@iestp-cajas.edu.pe', '955555333');
select * from docentes;

delete from docentes
where id=3;
-- ======================================================
-- TABLA: cursos
-- ======================================================
CREATE TABLE IF NOT EXISTS cursos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    creditos INT DEFAULT 3,
    horas_semanales INT DEFAULT 4,
    activo BOOLEAN DEFAULT TRUE
);
ALTER TABLE cursos 
ADD COLUMN  carrera_id INT,
ADD COLUMN ciclo VARCHAR(20);

-- Insertar cursos (actualizados)
INSERT INTO cursos (codigo, nombre, descripcion, creditos, horas_semanales, carrera_id, ciclo) VALUES
('DPW101', 'Desarrollo Web I', 'Fundamentos de HTML, CSS y JavaScript', 4, 6, 1, '3° Ciclo'),
('DPW102', 'Desarrollo Web II', 'Framework y bases de datos', 4, 6, 1, '4° Ciclo'),
('ADM101', 'Administración I', 'Principios de administración', 3, 4, 2, '3° Ciclo'),
('CON101', 'Contabilidad I', 'Fundamentos de contabilidad', 3, 4, 3, '3° Ciclo');

-- ======================================================
-- TABLA: carreras
-- ======================================================
CREATE TABLE IF NOT EXISTS carreras (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    activo BOOLEAN DEFAULT TRUE
);

ALTER TABLE cursos 
ADD FOREIGN KEY (carrera_id) REFERENCES carreras(id) ON DELETE SET NULL;


INSERT INTO carreras (nombre, descripcion) VALUES
('Diseño y Programación Web', 'Formación en desarrollo web y diseño digital'),
('Administración de Empresas', 'Gestión empresarial y administración'),
('Contabilidad', 'Contabilidad y finanzas'),
('Electrónica', 'Electrónica y automatización');
-- ======================================================
-- TABLA: asistencia (actualizada)
-- ======================================================
CREATE TABLE IF NOT EXISTS asistencia (
    id INT PRIMARY KEY AUTO_INCREMENT,
    matricula_id INT NOT NULL,
    fecha DATE NOT NULL,
    estado ENUM('presente', 'ausente', 'tardanza', 'justificado') DEFAULT 'ausente',
    observacion VARCHAR(255),
    hora_registro TIME DEFAULT now(),
    FOREIGN KEY (matricula_id) REFERENCES matricula(id) ON DELETE CASCADE,
    UNIQUE KEY unique_asistencia (matricula_id, fecha)
);
-- Insertar matrículas (relacionar estudiantes con cursos)
INSERT INTO matricula (estudiante_id, curso_id, fecha_matricula, estado) 
SELECT e.id, c.id, CURDATE(), 'activo'
FROM estudiantes e, cursos c
WHERE c.codigo = 'DPW101' AND e.id <= 19;


INSERT INTO asistencia (matricula_id, fecha, estado, observacion) 
SELECT m.id, CURDATE(), 'presente', 'Asistencia registrada'
FROM matricula m
WHERE m.curso_id = (SELECT id FROM cursos WHERE codigo = 'DPW101')
LIMIT 10;

-- ======================================================
-- TABLA: secciones
-- ======================================================
CREATE TABLE IF NOT EXISTS secciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    curso_id INT NOT NULL,
    docente_id INT NOT NULL,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    aula VARCHAR(20),
    horario VARCHAR(100),
    cupo_maximo INT DEFAULT 30,
    cupo_actual INT DEFAULT 0,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (curso_id) REFERENCES cursos(id) ON DELETE CASCADE,
    FOREIGN KEY (docente_id) REFERENCES docentes(id) ON DELETE CASCADE
);

-- ======================================================
-- TABLA: matricula
-- ======================================================
CREATE TABLE IF NOT EXISTS matricula (
    id INT PRIMARY KEY AUTO_INCREMENT,
    estudiante_id INT NOT NULL,
    seccion_id INT NOT NULL,
    fecha_matricula DATE NOT NULL,
    estado ENUM('activo', 'retirado', 'finalizado') DEFAULT 'activo',
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id) ON DELETE CASCADE,
    FOREIGN KEY (seccion_id) REFERENCES secciones(id) ON DELETE CASCADE
);
drop table matricula;
-- ======================================================
-- TABLA: asistencia
-- ======================================================
CREATE TABLE IF NOT EXISTS asistencia (
    id INT PRIMARY KEY AUTO_INCREMENT,
    matricula_id INT NOT NULL,
    fecha DATE NOT NULL,
    presente BOOLEAN DEFAULT FALSE,
    justificacion VARCHAR(255),
    hora_registro TIME DEFAULT NOW(),
    FOREIGN KEY (matricula_id) REFERENCES matricula(id) ON DELETE CASCADE
);

-- ======================================================
-- TABLA: notas
-- ======================================================
CREATE TABLE IF NOT EXISTS notas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    matricula_id INT NOT NULL,
    tipo_evaluacion ENUM('parcial', 'final', 'recuperacion', 'practica') NOT NULL,
    nota DECIMAL(4,2),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (matricula_id) REFERENCES matricula(id) ON DELETE CASCADE
);

-- ======================================================
-- TABLA: horarios
-- ======================================================
CREATE TABLE IF NOT EXISTS horarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    seccion_id INT NOT NULL,
    dia_semana ENUM('LUN', 'MAR', 'MIE', 'JUE', 'VIE', 'SAB') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    aula VARCHAR(20),
    FOREIGN KEY (seccion_id) REFERENCES secciones(id) ON DELETE CASCADE
);

-- ======================================================
-- TABLA: logs (actividad del sistema)
-- ======================================================
CREATE TABLE IF NOT EXISTS logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    accion VARCHAR(100) NOT NULL,
    descripcion TEXT,
    ip_address VARCHAR(45),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
);

-- ======================================================
-- INSERCIÓN DE DATOS DE EJEMPLO
-- ======================================================

-- Usuarios del sistema
INSERT INTO usuarios (username, password, email, nombre_completo, rol, activo) VALUES
('admin', 'admin123', 'admin@iestp-cajas.edu.pe', 'Administrador del Sistema', 'admin', 1),
('docente01', 'docente123', 'jperez@iestp-cajas.edu.pe', 'Juan Pérez Gómez', 'docente', 1),
('docente02', 'docente123', 'mgarcia@iestp-cajas.edu.pe', 'María García López', 'docente', 1),
('secretaria01', 'secre123', 'srojas@iestp-cajas.edu.pe', 'Sofía Rojas Martínez', 'secretaria', 1);

-- Estudiantes
INSERT INTO estudiantes (codigo, dni, nombre_completo, apellidos, nombres, carrera, ciclo, email, telefono) VALUES
('20250001', '60981811', 'ALANYA GAMARRA, Diego Sebastian', 'ALANYA GAMARRA', 'Diego Sebastian', 'Diseño y Programación Web', '3° Ciclo', 'diego.alanya@gmail.com', '900000001'),
('20250002', '60085115', 'ALCANTARA CAJA, Yhenner Yeins', 'ALCANTARA CAJA', 'Yhenner Yeins', 'Diseño y Programación Web', '3° Ciclo', 'yhenner.alcantara@gmail.com', '900000002'),
('20250003', '61203839', 'CAPARO TRUJILLANO, Axel Fabricio', 'CAPARO TRUJILLANO', 'Axel Fabricio', 'Diseño y Programación Web', '3° Ciclo', 'axel.caparo@gmail.com', '900000003'),
('20250004', '73611118', 'CONTRERAS HINOSTROZA, Jhon Edgar', 'CONTRERAS HINOSTROZA', 'Jhon Edgar', 'Diseño y Programación Web', '3° Ciclo', 'jhon.contreras@gmail.com', '900000004'),
('20250005', '61060784', 'CONTRERAS TRUJILLO, Rodrigo Alonso', 'CONTRERAS TRUJILLO', 'Rodrigo Alonso', 'Diseño y Programación Web', '3° Ciclo', 'rodrigo.contreras@gmail.com', '900000005'),
('20250006', '75047364', 'DAVILA SAMANIEGO, Franco Omar', 'DAVILA SAMANIEGO', 'Franco Omar', 'Diseño y Programación Web', '3° Ciclo', 'franco.davila@gmail.com', '900000006'),
('20250007', '61061388', 'FELIX CORDOVA, Alexis Yeshua', 'FELIX CORDOVA', 'Alexis Yeshua', 'Diseño y Programación Web', '3° Ciclo', 'alexis.felix@gmail.com', '900000007'),
('20250008', '75285913', 'FERNANDEZ HUACCHO, Denzel Dudikoff', 'FERNANDEZ HUACCHO', 'Denzel Dudikoff', 'Diseño y Programación Web', '3° Ciclo', 'denzel.fernandez@gmail.com', '900000008'),
('20250009', '75889758', 'FLORES CASTILLON, Antony Jhoseps', 'FLORES CASTILLON', 'Antony Jhoseps', 'Diseño y Programación Web', '3° Ciclo', 'antony.flores@gmail.com', '900000009'),
('20250010', '61114712', 'GASPAR ALIAGA, Rodrigo Alexis', 'GASPAR ALIAGA', 'Rodrigo Alexis', 'Diseño y Programación Web', '3° Ciclo', 'rodrigo.gaspar@gmail.com', '900000010'),
('20250011', '75610161', 'GRANADOS ORELLANA, Gustavo Piero', 'GRANADOS ORELLANA', 'Gustavo Piero', 'Diseño y Programación Web', '3° Ciclo', 'gustavo.granados@gmail.com', '900000011'),
('20250012', '61061245', 'LOPEZ PARADO, Juan Gabriel', 'LOPEZ PARADO', 'Juan Gabriel', 'Diseño y Programación Web', '3° Ciclo', 'juan.lopez@gmail.com', '900000012'),
('20250013', '71922520', 'LOYOLA REQUIEN, Jack Yuler', 'LOYOLA REQUIEN', 'Jack Yuler', 'Diseño y Programación Web', '3° Ciclo', 'jack.loyola@gmail.com', '900000013'),
('20250014', '62831340', 'MENDOZA PAUCAR, Carlos Alberto', 'MENDOZA PAUCAR', 'Carlos Alberto', 'Diseño y Programación Web', '3° Ciclo', 'carlos.mendoza@gmail.com', '900000014'),
('20250015', '61289866', 'PEREZ RAMOS, Shirley Yahana', 'PEREZ RAMOS', 'Shirley Yahana', 'Diseño y Programación Web', '3° Ciclo', 'shirley.perez@gmail.com', '900000015'),
('20250016', '81161462', 'RIVERA VASQUEZ, Cristhian', 'RIVERA VASQUEZ', 'Cristhian', 'Diseño y Programación Web', '3° Ciclo', 'cristhian.rivera@gmail.com', '900000016'),
('20250017', '60559919', 'ROQUE HURTADO, Dilber Estiben', 'ROQUE HURTADO', 'Dilber Estiben', 'Diseño y Programación Web', '3° Ciclo', 'dilber.roque@gmail.com', '900000017'),
('20250018', '70853743', 'ROSALES YAPIAS, Manuel Franz', 'ROSALES YAPIAS', 'Manuel Franz', 'Diseño y Programación Web', '3° Ciclo', 'manuel.rosales@gmail.com', '900000018'),
('20250019', '73423141', 'SANCHEZ BALDEON, Anamaria Del Pilar', 'SANCHEZ BALDEON', 'Anamaria Del Pilar', 'Diseño y Programación Web', '3° Ciclo', 'anamaria.sanchez@gmail.com', '900000019');

DELETE FROM estudiantes
WHERE codigo='E004';
-- Docentes
INSERT INTO docentes (codigo, nombre_completo, email, telefono, especialidad, fecha_contratacion) VALUES
('D001', 'Juan Pérez Gómez', 'jperez@iestp-cajas.edu.pe', '955555111', 'Matemáticas', '2020-03-01'),
('D002', 'María García López', 'mgarcia@iestp-cajas.edu.pe', '955555222', 'Programación', '2020-03-15'),
('D003', 'Carlos Ruiz Díaz', 'cruiz@iestp-cajas.edu.pe', '955555333', 'Física', '2021-04-01');

-- Cursos
INSERT INTO cursos (codigo, nombre, descripcion, creditos, horas_semanales) VALUES
('MAT101', 'Matemáticas I', 'Fundamentos de matemáticas para ingeniería', 4, 5),
('PRO102', 'Programación I', 'Introducción a la programación con Java', 4, 6),
('FIS103', 'Física I', 'Física básica para ingeniería', 4, 5),
('BD104', 'Bases de Datos', 'Fundamentos de bases de datos relacionales', 3, 4);

-- Secciones
INSERT INTO secciones (curso_id, docente_id, codigo, aula, horario, cupo_maximo, cupo_actual) VALUES
(1, 1, 'MAT101-A', 'Aula 101', 'LUN 08:00-10:00, MIE 08:00-10:00', 30, 4),
(2, 2, 'PRO102-A', 'Lab 201', 'MAR 09:00-11:00, JUE 09:00-11:00', 25, 0),
(3, 3, 'FIS103-A', 'Aula 102', 'LUN 10:00-12:00, VIE 10:00-12:00', 30, 0);

-- Matrículas
INSERT INTO matricula (estudiante_id, seccion_id, fecha_matricula, estado) VALUES
(1, 1, CURDATE(), 'activo'),
(2, 1, CURDATE(), 'activo'),
(3, 1, CURDATE(), 'activo'),
(4, 1, CURDATE(), 'activo');

-- Asistencia (última semana)
INSERT INTO asistencia (matricula_id, fecha, presente) VALUES
(1, CURDATE() - INTERVAL 1 DAY, 1),
(1, CURDATE() - INTERVAL 2 DAY, 1),
(1, CURDATE() - INTERVAL 3 DAY, 0),
(2, CURDATE() - INTERVAL 1 DAY, 1),
(2, CURDATE() - INTERVAL 2 DAY, 0),
(3, CURDATE() - INTERVAL 1 DAY, 1),
(4, CURDATE() - INTERVAL 1 DAY, 1);

-- Logs del sistema
INSERT INTO logs (usuario_id, accion, descripcion, ip_address) VALUES
(1, 'LOGIN', 'Inicio de sesión desde el dashboard', '127.0.0.1'),
(2, 'ASISTENCIA', 'Registró asistencia para el curso MAT101-A', '127.0.0.1'),
(1, 'UPDATE', 'Actualizó datos del estudiante Carlos Mendoza', '127.0.0.1'),
(3, 'LOGIN', 'Inicio de sesión desde el dashboard', '127.0.0.1');

-- ======================================================
-- CONSULTAS DE VERIFICACIÓN
-- ======================================================

-- Ver los usuarios
SELECT id, username, nombre_completo, rol, activo FROM usuarios;

-- Ver los cursos
SELECT * FROM cursos;

-- Ver las secciones con docente y curso
SELECT s.codigo, c.nombre AS curso, d.nombre_completo AS docente, s.aula, s.cupo_actual, s.cupo_maximo
FROM secciones s
JOIN cursos c ON s.curso_id = c.id
JOIN docentes d ON s.docente_id = d.id;

-- Resumen de asistencia
SELECT COUNT(*) AS total_asistencias,
       SUM(presente) AS presentes,
       ROUND(SUM(presente)/COUNT(*) * 100, 2) AS porcentaje
FROM asistencia;


select * from matricula;

alter table matricula
add COLUMN  curso_id varchar(20);

INSERT INTO matricula (estudiante_id, curso_id, fecha_matricula, estado) 
SELECT e.id, c.id, CURDATE(), 'activo'
FROM estudiantes e, cursos c
WHERE c.codigo = 'DPW101' AND e.id <= 1;