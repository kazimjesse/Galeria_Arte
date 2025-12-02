-- Insertar museos
EXEC insertar_museo('Museo Nacional', 'info@museonacional.com', 1950, '555-1000', 'Centro', 'Provincia1', 'Distrito1', 'Corregimiento1');
EXEC insertar_museo('Museo Moderno', 'contacto@modernomuseo.com', 2000, '555-2000', 'Norte', 'Provincia2', 'Distrito2', 'Corregimiento2');

-- Insertar empleados
EXEC insertar_empleado(101, 'Ana Torres', 'ana@museonacional.com', 'Centro', 'Provincia1', 'Distrito1', 'Corregimiento1', 1, 'Guía');
EXEC insertar_empleado(102, 'Luis Gómez', 'luis@modernomuseo.com', 'Norte', 'Provincia2', 'Distrito2', 'Corregimiento2', 2, 'Administrador');

-- Insertar teléfonos de empleados
EXEC insertar_telefono_empleado(101, '555-1010');
EXEC insertar_telefono_empleado(102, '555-2020');

-- Insertar artistas
EXEC insertar_artista('Pablo Picasso', 'España', TO_DATE('1881-10-25','YYYY-MM-DD'), 'Cubismo');
EXEC insertar_artista('Frida Kahlo', 'México', TO_DATE('1907-07-06','YYYY-MM-DD'), 'Surrealismo');

-- Insertar restauradores
EXEC insertar_restaurador('Carlos Ruiz', 'carlos@restaurador.com', '555-3030');
EXEC insertar_restaurador('Sofia Pérez', 'sofia@restaurador.com', '555-4040');

-- Insertar técnicas de restauradores
EXEC insertar_tecnica_restaurador(1, 'Óleo');
EXEC insertar_tecnica_restaurador(2, 'Acrílico');

-- Insertar exhibiciones
EXEC insertar_exhibicion('Expo Picasso', TO_DATE('2025-07-01','YYYY-MM-DD'), TO_DATE('2025-08-01','YYYY-MM-DD'), 1);
EXEC insertar_exhibicion('Expo Frida', TO_DATE('2025-09-01','YYYY-MM-DD'), TO_DATE('2025-10-01','YYYY-MM-DD'), 2);

-- Insertar usuarios
EXEC insertar_usuario(101, 'Ana Torres', 'ana@museonacional.com', 'NORMAL', 1, 'Guía', 'miclave123');
EXEC insertar_usuario(102, 'Luis Gómez', 'luis@modernomuseo.com', 'ADMIN', 2, 'Administrador', 'adminclave456');

-- Insertar obras de arte generales
EXEC insertar_obra_arte(1937, 'España', 'Guernica', 'PINTURA', 'Óleo', 'Cubismo', 1);
EXEC insertar_obra_arte(1940, 'México', 'Las dos Fridas', 'PINTURA', 'Óleo', 'Surrealismo', 2);

-- Insertar pinturas
EXEC insertar_pintura(1937, 'España', 'Guernica', 'Óleo', 'Cubismo', 1, 'Lienzo');
EXEC insertar_pintura(1940, 'México', 'Las dos Fridas', 'Óleo', 'Surrealismo', 2, 'Lienzo');

-- Insertar esculturas
EXEC insertar_escultura(1920, 'Italia', 'David', 'Mármol', 'Renacimiento', 1, 200, 500);
EXEC insertar_escultura(1950, 'Francia', 'El Pensador', 'Bronce', 'Realismo', 2, 180, 600);

-- Insertar estatuas
EXEC insertar_estatua(1925, 'Grecia', 'Venus', 'Piedra', 'Clásico', 1, 'Tallado', 'Blanco');
EXEC insertar_estatua(1960, 'Egipto', 'Faraón', 'Granito', 'Antiguo', 2, 'Esculpido', 'Gris');

-- Insertar otros tipos de obra
EXEC insertar_obra_otro(2000, 'Japón', 'Origami gigante', 'Papel', 'Contemporáneo', 1, 'Obra efímera');
EXEC insertar_obra_otro(2010, 'EEUU', 'Instalación luminosa', 'LED', 'Moderno', 2, 'Obra interactiva');