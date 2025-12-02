import { getConnection } from '../config/db.js';

export async function createMuseo(req, res) {
  const {
    nombre, correo, anio_fundacion,
    telefono, ubicacion, provincia, distrito, corregimiento
  } = req.body;

  let conn;
  try {
    conn = await getConnection();
    await conn.execute(
      `BEGIN insertar_museo(
         :p_nombre,
         :p_correo,
         :p_anio,
         :p_telefono,
         :p_ubicacion,
         :p_provincia,
         :p_distrito,
         :p_corregimiento
       ); END;`,
      {
        p_nombre:       nombre,
        p_correo:       correo,
        p_anio:         anio_fundacion,
        p_telefono:     telefono,
        p_ubicacion:    ubicacion,
        p_provincia:    provincia,
        p_distrito:     distrito,
        p_corregimiento: corregimiento
      }
    );
    await conn.commit();
    res.json({ message: 'Museo creado' });
  } catch (err) {
    console.error('createMuseo error:', err);
    res.status(500).json({ message: 'Error al crear museo' });
  } finally {
    if (conn) await conn.close();
  }
}
