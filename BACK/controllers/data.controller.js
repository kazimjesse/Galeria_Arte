import { getConnection } from '../config/db.js';
import oracledb from 'oracledb';

export async function createRestaurador(req, res) {
  const { nombre, correo, telefono } = req.body;
  let conn;
  try {
    conn = await getConnection();
    await conn.execute(
      `BEGIN insertar_restaurador(:nombre, :correo, :telefono); END;`,
      { nombre, correo, telefono }
    );
    await conn.commit();
    res.json({ message: 'Restaurador creado' });
  } catch (err) {
    console.error('createRestaurador error:', err);
    res.status(500).json({ message: 'Error al crear restaurador' });
  } finally {
    if (conn) await conn.close();
  }
}

export async function createArtista(req, res) {
  const { nombre, pais, fecha_nacimiento, estilo } = req.body;
  let conn;
  try {
    conn = await getConnection();
    await conn.execute(
      `BEGIN insertar_artista(:nombre, :pais, TO_DATE(:fecha, 'YYYY-MM-DD'), :estilo); END;`,
      { nombre, pais, fecha: fecha_nacimiento, estilo }
    );
    await conn.commit();
    res.json({ message: 'Artista creado' });
  } catch (err) {
    console.error('createArtista error:', err);
    res.status(500).json({ message: 'Error al crear artista' });
  } finally {
    if (conn) await conn.close();
  }
}

export async function listRestauradores(req, res) {
  let conn;
  try {
    conn = await getConnection();
    const result = await conn.execute(
      `SELECT cedula, nombre FROM Restaurador`,
      [],
      { outFormat: oracledb.OUT_FORMAT_OBJECT }
    );
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error cargando restauradores' });
  } finally {
    if (conn) await conn.close();
  }
}

export async function listExhibiciones(req, res) {
  let conn;
  try {
    conn = await getConnection();
    const result = await conn.execute(
      `SELECT codigo, nombre FROM Exhibicion`,
      [],
      { outFormat: oracledb.OUT_FORMAT_OBJECT }
    );
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error cargando exhibiciones' });
  } finally {
    if (conn) await conn.close();
  }
}

export async function listArtistas(req, res) {
  let conn;
  try {
    conn = await getConnection();
    const result = await conn.execute(
      `SELECT id, nombre FROM Artista`,
      [],
      { outFormat: oracledb.OUT_FORMAT_OBJECT }
    );
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error cargando artistas' });
  } finally {
    if (conn) await conn.close();
  }
}
