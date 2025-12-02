-- Proyecto Final: Modelado de Base de Datos para un Museo (Oracle)

--Secuencias

-- Crear secuencia para Auditoria_Obra
CREATE SEQUENCE seq_auditoria_obra
START WITH 1
INCREMENT BY 1
NOMAXVALUE
MINVALUE 1
NOCYCLE;

CREATE SEQUENCE seq_obra_arte
START WITH 1
INCREMENT BY 1
NOMAXVALUE
MINVALUE 1
NOCYCLE;

CREATE SEQUENCE seq_museo START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_artista START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_restaurador START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_exhibicion START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

--Creacion de tablas

CREATE TABLE Museo (
  id              NUMBER PRIMARY KEY,
  nombre          VARCHAR2(255) NOT NULL,
  correo          VARCHAR2(255),
  anio_fundacion  NUMBER,
  telefono        VARCHAR2(50),
  ubicacion       VARCHAR2(255),
  provincia       VARCHAR2(100),
  distrito        VARCHAR2(100),
  corregimiento   VARCHAR2(100)
);

CREATE TABLE Empleado (
  cedula          NUMBER PRIMARY KEY,
  nombre          VARCHAR2(255) NOT NULL,
  correo          VARCHAR2(255),
  ubicacion       VARCHAR2(255),
  provincia       VARCHAR2(100),
  distrito        VARCHAR2(100),
  corregimiento   VARCHAR2(100),
  id_museo        NUMBER NOT NULL,
  cargo           VARCHAR2(100),
  CONSTRAINT fk_empleado_museo
      FOREIGN KEY (id_museo) REFERENCES Museo(id)
);

CREATE TABLE Telefono_Empleado (
  cedula   NUMBER,
  telefono VARCHAR2(50),
  PRIMARY KEY (cedula, telefono),
  CONSTRAINT fk_tel_empleado
      FOREIGN KEY (cedula) REFERENCES Empleado(cedula)
);

CREATE TABLE Artista (
  id               NUMBER PRIMARY KEY,
  nombre           VARCHAR2(255),
  pais             VARCHAR2(100),
  fecha_nacimiento DATE,
  estilo           VARCHAR2(100)
);

CREATE TABLE Restaurador (
  cedula   NUMBER PRIMARY KEY,
  nombre   VARCHAR2(255),
  correo   VARCHAR2(255),
  telefono VARCHAR2(50)
);

CREATE TABLE Tecnicas_Restaurador (
  cedula  NUMBER,
  tecnica VARCHAR2(255),
  PRIMARY KEY (cedula, tecnica),
  CONSTRAINT fk_tec_restaurador
      FOREIGN KEY (cedula) REFERENCES Restaurador(cedula)
);

CREATE TABLE Exhibicion (
  codigo        NUMBER PRIMARY KEY,
  nombre        VARCHAR2(255) NOT NULL,
  fecha_inicio  DATE,
  fecha_fin     DATE,
  id_museo      NUMBER NOT NULL,
  CONSTRAINT fk_exhibicion_museo
      FOREIGN KEY (id_museo) REFERENCES Museo(id)
);

CREATE TABLE Obra_Arte (
  id          NUMBER PRIMARY KEY,
  anio        NUMBER,
  origen      VARCHAR2(255),
  descripcion VARCHAR2(1000),
  tipo        VARCHAR2(100),     
  material    VARCHAR2(100),
  estilo      VARCHAR2(100),
  id_artista  NUMBER NOT NULL,
  CONSTRAINT fk_obra_artista
      FOREIGN KEY (id_artista) REFERENCES Artista(id)
);

-- Cada subclase solo guarda sus atributos propios.
-- La PK es FK a Obra_Arte (modelado “table‑per‑subclass”).

CREATE TABLE Pintura (
  id       NUMBER PRIMARY KEY,
  soporte  VARCHAR2(100),  
  CONSTRAINT fk_pintura_obra
      FOREIGN KEY (id) REFERENCES Obra_Arte(id)
);

CREATE TABLE Escultura (
  id      NUMBER PRIMARY KEY,
  altura  NUMBER,
  peso    NUMBER,
  CONSTRAINT fk_escultura_obra
      FOREIGN KEY (id) REFERENCES Obra_Arte(id)
);

CREATE TABLE Estatua (
  id       NUMBER PRIMARY KEY,
  tecnica  VARCHAR2(255),
  color    VARCHAR2(100),
  CONSTRAINT fk_estatua_obra
      FOREIGN KEY (id) REFERENCES Obra_Arte(id)
);

CREATE TABLE Otro (
  id          NUMBER PRIMARY KEY,
  comentario  VARCHAR2(1000),
  CONSTRAINT fk_otro_obra
      FOREIGN KEY (id) REFERENCES Obra_Arte(id)
);

CREATE TABLE Arte_Exhibicion (
  id     NUMBER,
  codigo NUMBER,
  PRIMARY KEY (id, codigo),
  CONSTRAINT fk_ae_obra        FOREIGN KEY (id)     REFERENCES Obra_Arte(id),
  CONSTRAINT fk_ae_exhibicion  FOREIGN KEY (codigo) REFERENCES Exhibicion(codigo)
);

CREATE TABLE Arte_Restaurador (
  id      NUMBER,
  cedula  NUMBER,
  fecha   DATE,
  PRIMARY KEY (id, cedula),
  CONSTRAINT fk_ar_obra         FOREIGN KEY (id)     REFERENCES Obra_Arte(id),
  CONSTRAINT fk_ar_restaurador  FOREIGN KEY (cedula) REFERENCES Restaurador(cedula)
);

--Tabla para registrar usuarios del sistema

CREATE TABLE Usuario (
    cedula      NUMBER PRIMARY KEY,
    nombre      VARCHAR2(255) NOT NULL,
    correo      VARCHAR2(255),
    tipo        VARCHAR2(20) NOT NULL, -- 'ADMIN' o 'NORMAL'
    id_museo    NUMBER NOT NULL,
    cargo       VARCHAR2(100),
    password    VARCHAR2(100),
    CONSTRAINT fk_usuario_museo FOREIGN KEY (id_museo) REFERENCES Museo(id)
);



--Procedimientos para insertar datos en las tablas  

-- Insertar Museo
CREATE OR REPLACE PROCEDURE insertar_museo(
    p_nombre         IN Museo.nombre%TYPE,
    p_correo         IN Museo.correo%TYPE,
    p_anio_fundacion IN Museo.anio_fundacion%TYPE,
    p_telefono       IN Museo.telefono%TYPE,
    p_ubicacion      IN Museo.ubicacion%TYPE,
    p_provincia      IN Museo.provincia%TYPE,
    p_distrito       IN Museo.distrito%TYPE,
    p_corregimiento  IN Museo.corregimiento%TYPE
) AS
    v_id Museo.id%TYPE;
BEGIN
    v_id := seq_museo.NEXTVAL;
    INSERT INTO Museo(id, nombre, correo, anio_fundacion, telefono, ubicacion, provincia, distrito, corregimiento)
    VALUES (v_id, p_nombre, p_correo, p_anio_fundacion, p_telefono, p_ubicacion, p_provincia, p_distrito, p_corregimiento);
    DBMS_OUTPUT.PUT_LINE('Museo insertado con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar museo: ' || SQLERRM);
END insertar_museo;
/

-- Insertar Empleado
CREATE OR REPLACE PROCEDURE insertar_empleado(
    p_cedula        IN Empleado.cedula%TYPE,
    p_nombre        IN Empleado.nombre%TYPE,
    p_correo        IN Empleado.correo%TYPE,
    p_ubicacion     IN Empleado.ubicacion%TYPE,
    p_provincia     IN Empleado.provincia%TYPE,
    p_distrito      IN Empleado.distrito%TYPE,
    p_corregimiento IN Empleado.corregimiento%TYPE,
    p_id_museo      IN Empleado.id_museo%TYPE,
    p_cargo         IN Empleado.cargo%TYPE
) AS
BEGIN
    INSERT INTO Empleado(cedula, nombre, correo, ubicacion, provincia, distrito, corregimiento, id_museo, cargo)
    VALUES (p_cedula, p_nombre, p_correo, p_ubicacion, p_provincia, p_distrito, p_corregimiento, p_id_museo, p_cargo);
    DBMS_OUTPUT.PUT_LINE('Empleado insertado con cédula: ' || p_cedula);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar empleado: ' || SQLERRM);
END insertar_empleado;
/

-- Insertar Teléfono de Empleado
CREATE OR REPLACE PROCEDURE insertar_telefono_empleado(
    p_cedula   IN Telefono_Empleado.cedula%TYPE,
    p_telefono IN Telefono_Empleado.telefono%TYPE
) AS
BEGIN
    INSERT INTO Telefono_Empleado(cedula, telefono)
    VALUES (p_cedula, p_telefono);
    DBMS_OUTPUT.PUT_LINE('Teléfono insertado para empleado: ' || p_cedula);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar teléfono de empleado: ' || SQLERRM);
END insertar_telefono_empleado;
/

-- Insertar Artista
CREATE OR REPLACE PROCEDURE insertar_artista(
    p_nombre           IN Artista.nombre%TYPE,
    p_pais             IN Artista.pais%TYPE,
    p_fecha_nacimiento IN Artista.fecha_nacimiento%TYPE,
    p_estilo           IN Artista.estilo%TYPE
) AS
    v_id Artista.id%TYPE;
BEGIN
    v_id := seq_artista.NEXTVAL;
    INSERT INTO Artista(id, nombre, pais, fecha_nacimiento, estilo)
    VALUES (v_id, p_nombre, p_pais, p_fecha_nacimiento, p_estilo);
    DBMS_OUTPUT.PUT_LINE('Artista insertado con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar artista: ' || SQLERRM);
END insertar_artista;
/

-- Insertar Restaurador
CREATE OR REPLACE PROCEDURE insertar_restaurador(
    p_nombre   IN Restaurador.nombre%TYPE,
    p_correo   IN Restaurador.correo%TYPE,
    p_telefono IN Restaurador.telefono%TYPE
) AS
    v_cedula Restaurador.cedula%TYPE;
BEGIN
    v_cedula := seq_restaurador.NEXTVAL;
    INSERT INTO Restaurador(cedula, nombre, correo, telefono)
    VALUES (v_cedula, p_nombre, p_correo, p_telefono);
    DBMS_OUTPUT.PUT_LINE('Restaurador insertado con cédula: ' || v_cedula);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar restaurador: ' || SQLERRM);
END insertar_restaurador;
/

-- Insertar Técnica de Restaurador
CREATE OR REPLACE PROCEDURE insertar_tecnica_restaurador(
    p_cedula IN Tecnicas_Restaurador.cedula%TYPE,
    p_tecnica IN Tecnicas_Restaurador.tecnica%TYPE
) AS
BEGIN
    INSERT INTO Tecnicas_Restaurador(cedula, tecnica)
    VALUES (p_cedula, p_tecnica);
    DBMS_OUTPUT.PUT_LINE('Técnica insertada para restaurador: ' || p_cedula);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar técnica de restaurador: ' || SQLERRM);
END insertar_tecnica_restaurador;
/

-- Insertar Exhibición
CREATE OR REPLACE PROCEDURE insertar_exhibicion(
    p_nombre        IN Exhibicion.nombre%TYPE,
    p_fecha_inicio  IN Exhibicion.fecha_inicio%TYPE,
    p_fecha_fin     IN Exhibicion.fecha_fin%TYPE,
    p_id_museo      IN Exhibicion.id_museo%TYPE
) AS
    v_codigo Exhibicion.codigo%TYPE;
BEGIN
    v_codigo := seq_exhibicion.NEXTVAL;
    INSERT INTO Exhibicion(codigo, nombre, fecha_inicio, fecha_fin, id_museo)
    VALUES (v_codigo, p_nombre, p_fecha_inicio, p_fecha_fin, p_id_museo);
    DBMS_OUTPUT.PUT_LINE('Exhibición insertada con código: ' || v_codigo);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar exhibición: ' || SQLERRM);
END insertar_exhibicion;
/

-- Insertar Usuario
CREATE OR REPLACE PROCEDURE insertar_usuario(
    p_cedula      IN Usuario.cedula%TYPE,
    p_nombre      IN Usuario.nombre%TYPE,
    p_correo      IN Usuario.correo%TYPE,
    p_tipo        IN Usuario.tipo%TYPE,
    p_id_museo    IN Usuario.id_museo%TYPE,
    p_cargo       IN Usuario.cargo%TYPE,
    p_password    IN Usuario.password%TYPE
) AS
BEGIN
    INSERT INTO Usuario(cedula, nombre, correo, tipo, id_museo, cargo, password)
    VALUES (
      p_cedula, p_nombre, p_correo, p_tipo, p_id_museo, p_cargo, p_password
    );
    DBMS_OUTPUT.PUT_LINE('Usuario insertado con cédula: ' || p_cedula);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar usuario: ' || SQLERRM);
END insertar_usuario;
/


-- Insertar Pintura
CREATE OR REPLACE PROCEDURE insertar_pintura(
    p_anio        IN Obra_Arte.anio%TYPE,
    p_origen      IN Obra_Arte.origen%TYPE,
    p_descripcion IN Obra_Arte.descripcion%TYPE,
    p_material    IN Obra_Arte.material%TYPE,
    p_estilo      IN Obra_Arte.estilo%TYPE,
    p_id_artista  IN Obra_Arte.id_artista%TYPE,
    p_soporte     IN Pintura.soporte%TYPE
) AS
    v_id Obra_Arte.id%TYPE;
BEGIN
    v_id := seq_obra_arte.NEXTVAL;
    INSERT INTO Obra_Arte(id, anio, origen, descripcion, tipo, material, estilo, id_artista)
    VALUES (v_id, p_anio, p_origen, p_descripcion, 'PINTURA', p_material, p_estilo, p_id_artista);
    INSERT INTO Pintura(id, soporte) VALUES (v_id, p_soporte);
    DBMS_OUTPUT.PUT_LINE('Pintura insertada con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar pintura: ' || SQLERRM);
END insertar_pintura;
/

-- Insertar Escultura
CREATE OR REPLACE PROCEDURE insertar_escultura(
    p_anio        IN Obra_Arte.anio%TYPE,
    p_origen      IN Obra_Arte.origen%TYPE,
    p_descripcion IN Obra_Arte.descripcion%TYPE,
    p_material    IN Obra_Arte.material%TYPE,
    p_estilo      IN Obra_Arte.estilo%TYPE,
    p_id_artista  IN Obra_Arte.id_artista%TYPE,
    p_altura      IN Escultura.altura%TYPE,
    p_peso        IN Escultura.peso%TYPE
) AS
    v_id Obra_Arte.id%TYPE;
BEGIN
    v_id := seq_obra_arte.NEXTVAL;
    INSERT INTO Obra_Arte(id, anio, origen, descripcion, tipo, material, estilo, id_artista)
    VALUES (v_id, p_anio, p_origen, p_descripcion, 'ESCULTURA', p_material, p_estilo, p_id_artista);
    INSERT INTO Escultura(id, altura, peso) VALUES (v_id, p_altura, p_peso);
    DBMS_OUTPUT.PUT_LINE('Escultura insertada con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar escultura: ' || SQLERRM);
END insertar_escultura;
/

-- Insertar Estatua
CREATE OR REPLACE PROCEDURE insertar_estatua(
    p_anio        IN Obra_Arte.anio%TYPE,
    p_origen      IN Obra_Arte.origen%TYPE,
    p_descripcion IN Obra_Arte.descripcion%TYPE,
    p_material    IN Obra_Arte.material%TYPE,
    p_estilo      IN Obra_Arte.estilo%TYPE,
    p_id_artista  IN Obra_Arte.id_artista%TYPE,
    p_tecnica     IN Estatua.tecnica%TYPE,
    p_color       IN Estatua.color%TYPE
) AS
    v_id Obra_Arte.id%TYPE;
BEGIN
    v_id := seq_obra_arte.NEXTVAL;
    INSERT INTO Obra_Arte(id, anio, origen, descripcion, tipo, material, estilo, id_artista)
    VALUES (v_id, p_anio, p_origen, p_descripcion, 'ESTATUA', p_material, p_estilo, p_id_artista);
    INSERT INTO Estatua(id, tecnica, color) VALUES (v_id, p_tecnica, p_color);
    DBMS_OUTPUT.PUT_LINE('Estatua insertada con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar estatua: ' || SQLERRM);
END insertar_estatua;
/

-- Insertar Otro tipo de obra
CREATE OR REPLACE PROCEDURE insertar_obra_otro(
    p_anio        IN Obra_Arte.anio%TYPE,
    p_origen      IN Obra_Arte.origen%TYPE,
    p_descripcion IN Obra_Arte.descripcion%TYPE,
    p_material    IN Obra_Arte.material%TYPE,
    p_estilo      IN Obra_Arte.estilo%TYPE,
    p_id_artista  IN Obra_Arte.id_artista%TYPE,
    p_comentario  IN Otro.comentario%TYPE
) AS
    v_id Obra_Arte.id%TYPE;
BEGIN
    v_id := seq_obra_arte.NEXTVAL;
    INSERT INTO Obra_Arte(id, anio, origen, descripcion, tipo, material, estilo, id_artista)
    VALUES (v_id, p_anio, p_origen, p_descripcion, 'OTRO', p_material, p_estilo, p_id_artista);
    INSERT INTO Otro(id, comentario) VALUES (v_id, p_comentario);
    DBMS_OUTPUT.PUT_LINE('Obra (otro) insertada con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar obra otro: ' || SQLERRM);
END insertar_obra_otro;
/



-- Insertar Obra_Arte
CREATE OR REPLACE PROCEDURE insertar_obra_arte(
    p_anio        IN Obra_Arte.anio%TYPE,
    p_origen      IN Obra_Arte.origen%TYPE,
    p_descripcion IN Obra_Arte.descripcion%TYPE,
    p_tipo        IN Obra_Arte.tipo%TYPE,
    p_material    IN Obra_Arte.material%TYPE,
    p_estilo      IN Obra_Arte.estilo%TYPE,
    p_id_artista  IN Obra_Arte.id_artista%TYPE
) AS
    v_id Obra_Arte.id%TYPE;
BEGIN
    v_id := seq_obra_arte.NEXTVAL;
    INSERT INTO Obra_Arte(id, anio, origen, descripcion, tipo, material, estilo, id_artista)
    VALUES (v_id, p_anio, p_origen, p_descripcion, p_tipo, p_material, p_estilo, p_id_artista);
    DBMS_OUTPUT.PUT_LINE('Obra de arte insertada con ID: ' || v_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al insertar obra de arte: ' || SQLERRM);
END insertar_obra_arte;
/

-- Función: Total de obras por tipo
CREATE OR REPLACE FUNCTION total_obras_tipo(p_tipo IN VARCHAR2) RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_total FROM Obra_Arte WHERE tipo = UPPER(p_tipo);
    RETURN v_total;
EXCEPTION
    WHEN OTHERS THEN
        RETURN -1;
END total_obras_tipo;
/

-- Procedimiento: Listar obras de una exhibición (con cursor y control de salida)
CREATE OR REPLACE PROCEDURE listar_obras_exhibicion(p_codigo IN NUMBER) IS
    CURSOR c_obras IS
        SELECT oa.id, oa.descripcion, oa.tipo
        FROM Arte_Exhibicion ae
        JOIN Obra_Arte oa ON ae.id = oa.id
        WHERE ae.codigo = p_codigo;
    v_id Obra_Arte.id%TYPE;
    v_desc Obra_Arte.descripcion%TYPE;
    v_tipo Obra_Arte.tipo%TYPE;
BEGIN
    OPEN c_obras;
    LOOP
        FETCH c_obras INTO v_id, v_desc, v_tipo;
        EXIT WHEN c_obras%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Obra ID: ' || v_id || ' - ' || v_desc || ' (' || v_tipo || ')');
    END LOOP;
    CLOSE c_obras;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al listar obras de la exhibición: ' || SQLERRM);
END listar_obras_exhibicion;
/

-- Procedimiento para insertar en Arte_Restaurador
CREATE OR REPLACE PROCEDURE insertar_arte_restaurador(
  p_id      IN Obra_Arte.id%TYPE,
  p_cedula  IN Restaurador.cedula%TYPE,
  p_fecha   IN Arte_Restaurador.fecha%TYPE
) AS
BEGIN
  INSERT INTO Arte_Restaurador (id, cedula, fecha)
  VALUES (p_id, p_cedula, p_fecha);

  
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(
      'Error en insertar_arte_restaurador: ' || SQLERRM
    );
END insertar_arte_restaurador;
/

-- Procedimiento para insertar en Arte_Exhibicion
CREATE OR REPLACE PROCEDURE insertar_arte_exhibicion(
  p_id     IN Obra_Arte.id%TYPE,
  p_codigo IN Exhibicion.codigo%TYPE
) AS
BEGIN
  INSERT INTO Arte_Exhibicion (id, codigo)
  VALUES (p_id, p_codigo);

 
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(
      'Error en insertar_arte_exhibicion: ' || SQLERRM
    );
END insertar_arte_exhibicion;
/

-- Trigger usando la secuencia

CREATE TABLE Auditoria_Obra (
    id_auditoria NUMBER PRIMARY KEY,
    id_obra      NUMBER,
    accion       VARCHAR2(20),
    usuario      VARCHAR2(255),
    fecha_auditoria TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE OR REPLACE TRIGGER trg_auditoria_obra
AFTER INSERT OR UPDATE OR DELETE ON Obra_Arte
FOR EACH ROW
DECLARE
    v_id NUMBER;
BEGIN
    v_id := seq_auditoria_obra.NEXTVAL;
    IF INSERTING THEN
        INSERT INTO Auditoria_Obra(id_auditoria, id_obra, accion, usuario)
        VALUES (v_id, :NEW.id, 'INSERT', USER);
    ELSIF UPDATING THEN
        INSERT INTO Auditoria_Obra(id_auditoria, id_obra, accion, usuario)
        VALUES (v_id, :NEW.id, 'UPDATE', USER);
    ELSIF DELETING THEN
        INSERT INTO Auditoria_Obra(id_auditoria, id_obra, accion, usuario)
        VALUES (v_id, :OLD.id, 'DELETE', USER);
    END IF;
END;
/