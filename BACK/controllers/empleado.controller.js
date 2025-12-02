import { getConnection } from '../config/db.js';
import oracledb from 'oracledb';

export async function createEmpleado(req, res) {
  const {
    cedula,
    nombre,
    correo,
    ubicacion,
    provincia,
    distrito,
    corregimiento,
    id_museo,
    cargo,
    telefonos  // array de strings
  } = req.body;

  let conn;
  try {
    conn = await getConnection();

    // 1) Insertar el empleado
    await conn.execute(
      `BEGIN insertar_empleado(
         :p_cedula, :p_nombre, :p_correo, :p_ubicacion,
         :p_provincia, :p_distrito, :p_corregimiento,
         :p_id_museo, :p_cargo
       ); END;`,
      {
        p_cedula:        Number(cedula),
        p_nombre:        nombre,
        p_correo:        correo,
        p_ubicacion:     ubicacion,
        p_provincia:     provincia,
        p_distrito:      distrito,
        p_corregimiento: corregimiento,
        p_id_museo:      Number(id_museo),
        p_cargo:         cargo
      }
    );

    // 2) Insertar cada teléfono
    for (const tel of telefonos || []) {
      await conn.execute(
        `BEGIN insertar_telefono_empleado(:p_cedula, :p_telefono); END;`,
        { p_cedula: Number(cedula), p_telefono: tel }
      );
    }

    await conn.commit();
    res.json({ message: 'Empleado y teléfonos creados' });
  } catch (err) {
    console.error('createEmpleado error:', err);
    res.status(500).json({ message: 'Error al crear empleado' });
  } finally {
    if (conn) await conn.close();
  }
}

export async function listMuseos(req, res) {
  let conn;
  try {
    conn = await getConnection();
    const result = await conn.execute(
      `SELECT id, nombre FROM Museo`,
      [],
      { outFormat: oracledb.OUT_FORMAT_OBJECT }
    );
    res.json(result.rows);
  } catch (err) {
    console.error('listMuseos error:', err);
    res.status(500).json({ message: 'Error cargando museos' });
  } finally {
    if (conn) await conn.close();
  }
}
