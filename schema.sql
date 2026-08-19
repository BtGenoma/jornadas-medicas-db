CREATE DATABASE IF NOT EXISTS jornadas_medicas;
USE jornadas_medicas;

-- ============================================
-- 1. REGION
-- ============================================
CREATE TABLE REGION (
    id_region INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    estado_pais VARCHAR(100)
);

-- ============================================
-- 2. PACIENTE
-- ============================================
CREATE TABLE PACIENTE (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido_paterno VARCHAR(100),
    apellido_materno VARCHAR(100),
    fecha_nacimiento DATE,
    sexo VARCHAR(20),
    telefono VARCHAR(20),
    correo VARCHAR(150),
    tipo_poblacion VARCHAR(20)
);

-- ============================================
-- 3. CLINICA
-- ============================================
CREATE TABLE CLINICA (
    id_clinica INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    direccion VARCHAR(250),
    telefono VARCHAR(20),
    id_region INT NOT NULL,
    estado VARCHAR(20),

    CONSTRAINT fk_clinica_region
        FOREIGN KEY (id_region)
        REFERENCES REGION(id_region)
);

-- ============================================
-- 4. UNIDAD_MOVIL
-- ============================================
CREATE TABLE UNIDAD_MOVIL (
    id_unidad_movil INT AUTO_INCREMENT PRIMARY KEY,
    identificador_unidad VARCHAR(50),
    descripcion VARCHAR(200),
    estado VARCHAR(30)
);

-- ============================================
-- 5. CAMPANA
-- ============================================
CREATE TABLE CAMPANA (
    id_campana INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion TEXT,
    tipo_servicio VARCHAR(50),
    objetivo TEXT,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(20)
);

-- ============================================
-- 6. BRIGADA
-- ============================================
CREATE TABLE BRIGADA (
    id_brigada INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion TEXT,
    estado VARCHAR(20)
);

-- ============================================
-- 7. PERSONAL_SALUD
-- ============================================
CREATE TABLE PERSONAL_SALUD (
    id_personal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido_paterno VARCHAR(100),
    apellido_materno VARCHAR(100),
    tipo_personal VARCHAR(20),
    telefono VARCHAR(20),
    correo VARCHAR(150),
    id_brigada INT NOT NULL,

    CONSTRAINT fk_personal_brigada
        FOREIGN KEY (id_brigada)
        REFERENCES BRIGADA(id_brigada)
);

-- ============================================
-- 8. MEDICO
-- ============================================
CREATE TABLE MEDICO (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    id_personal INT NOT NULL UNIQUE,
    tipo_medico VARCHAR(20),
    especialidad VARCHAR(100),
    cedula_profesional VARCHAR(50),

    CONSTRAINT fk_medico_personal
        FOREIGN KEY (id_personal)
        REFERENCES PERSONAL_SALUD(id_personal)
);

-- ============================================
-- 9. INSTRUCTOR
-- ============================================
CREATE TABLE INSTRUCTOR (
    id_instructor INT AUTO_INCREMENT PRIMARY KEY,
    id_personal INT NOT NULL UNIQUE,
    area VARCHAR(100),
    especialidad_taller VARCHAR(150),

    CONSTRAINT fk_instructor_personal
        FOREIGN KEY (id_personal)
        REFERENCES PERSONAL_SALUD(id_personal)
);

-- ============================================
-- 10. TURNO
-- ============================================
CREATE TABLE TURNO (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20),
    hora_inicio TIME,
    hora_fin TIME
);

-- ============================================
-- 11. JORNADA
-- ============================================
CREATE TABLE JORNADA (
    id_jornada INT AUTO_INCREMENT PRIMARY KEY,
    id_campana INT NOT NULL,
    id_region INT NOT NULL,
    id_brigada INT NOT NULL,
    id_clinica INT,
    id_unidad_movil INT,
    fecha DATE,
    hora_inicio TIME,
    hora_fin TIME,
    modalidad VARCHAR(10),
    estado VARCHAR(20),

    CONSTRAINT fk_jornada_campana
        FOREIGN KEY (id_campana)
        REFERENCES CAMPANA(id_campana),

    CONSTRAINT fk_jornada_region
        FOREIGN KEY (id_region)
        REFERENCES REGION(id_region),

    CONSTRAINT fk_jornada_brigada
        FOREIGN KEY (id_brigada)
        REFERENCES BRIGADA(id_brigada),

    CONSTRAINT fk_jornada_clinica
        FOREIGN KEY (id_clinica)
        REFERENCES CLINICA(id_clinica),

    CONSTRAINT fk_jornada_unidad
        FOREIGN KEY (id_unidad_movil)
        REFERENCES UNIDAD_MOVIL(id_unidad_movil)
);

-- ============================================
-- 12. CITA
-- ============================================
CREATE TABLE CITA (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_jornada INT NOT NULL,
    id_turno INT NOT NULL,
    fecha_registro DATETIME,
    estado VARCHAR(20),

    CONSTRAINT uq_cita_paciente_jornada
        UNIQUE (id_paciente, id_jornada),

    CONSTRAINT fk_cita_paciente
        FOREIGN KEY (id_paciente)
        REFERENCES PACIENTE(id_paciente),

    CONSTRAINT fk_cita_jornada
        FOREIGN KEY (id_jornada)
        REFERENCES JORNADA(id_jornada),

    CONSTRAINT fk_cita_turno
        FOREIGN KEY (id_turno)
        REFERENCES TURNO(id_turno)
);

-- ============================================
-- 13. MEDICO - ATENCION CLINICA
-- ============================================
CREATE TABLE ATENCION_CLINICA (
    id_atencion INT AUTO_INCREMENT PRIMARY KEY,
    id_cita INT NOT NULL UNIQUE,
    id_medico INT NOT NULL,
    fecha_atencion DATETIME,
    motivo TEXT,
    notas TEXT,
    resultados TEXT,
    observaciones TEXT,

    CONSTRAINT fk_atencion_cita
        FOREIGN KEY (id_cita)
        REFERENCES CITA(id_cita),

    CONSTRAINT fk_atencion_medico
        FOREIGN KEY (id_medico)
        REFERENCES MEDICO(id_medico)
);

-- ============================================
-- 14. INSUMO
-- ============================================
CREATE TABLE INSUMO (
    id_insumo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    tipo VARCHAR(30),
    unidad_medida VARCHAR(30),
    existencia INT,
    estado VARCHAR(20)
);

-- ============================================
-- 15. ASIGNACION_INSUMO
-- ============================================
CREATE TABLE ASIGNACION_INSUMO (
    id_asignacion INT AUTO_INCREMENT PRIMARY KEY,
    id_jornada INT NOT NULL,
    id_insumo INT NOT NULL,
    cantidad_asignada INT,
    fecha_asignacion DATETIME,

    CONSTRAINT fk_asignacion_jornada
        FOREIGN KEY (id_jornada)
        REFERENCES JORNADA(id_jornada),

    CONSTRAINT fk_asignacion_insumo
        FOREIGN KEY (id_insumo)
        REFERENCES INSUMO(id_insumo)
);

-- ============================================
-- 16. USO_INSUMO
-- ============================================
CREATE TABLE USO_INSUMO (
    id_uso INT AUTO_INCREMENT PRIMARY KEY,
    id_asignacion INT NOT NULL,
    id_turno INT NOT NULL,
    cantidad_utilizada INT,
    fecha_uso DATETIME,

    CONSTRAINT fk_uso_asignacion
        FOREIGN KEY (id_asignacion)
        REFERENCES ASIGNACION_INSUMO(id_asignacion),

    CONSTRAINT fk_uso_turno
        FOREIGN KEY (id_turno)
        REFERENCES TURNO(id_turno)
);
