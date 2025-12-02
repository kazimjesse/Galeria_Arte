// controllers/search.controller.js
import { getConnection } from '../config/db.js';
import oracledb from 'oracledb';

export async function getById(req, res) {
  const { category, id } = req.params;
  if (!category || !id) {
    return res.status(400).json({ message: 'Categoría e ID requeridos' });
  }

  let sql, binds = { id: Number(id) };
  switch (category) {
    case 'Museo':
      sql = `SELECT * FROM Museo WHERE id = :id`;
      break;
    case 'Obra de Arte':
      sql = `SELECT * FROM Obra_Arte WHERE id = :id`;
      break;
    case 'Empleado':
      sql = `SELECT * FROM Empleado WHERE cedula = :id`;
      break;
    case 'Restaurador':
      sql = `SELECT * FROM Restaurador WHERE cedula = :id`;
      break;
    case 'Artista':
      sql = `SELECT * FROM Artista WHERE id = :id`;
      break;
    default:
      return res.status(400).json({ message: 'Categoría no válida' });
  }

  let conn;
  try {
    conn = await getConnection();
    const result = await conn.execute(sql, binds, { outFormat: oracledb.OUT_FORMAT_OBJECT });
    if (result.rows.length === 0) {
      return res.status(404).json({ message: 'Registro no encontrado' });
    }
    res.json(result.rows[0]);
    console.log(result.rows[0])
  } catch (err) {
    console.error('getById error:', err);
    res.status(500).json({ message: 'Error interno' });
  } finally {
    if (conn) await conn.close();
  }
}

export async function search(req, res) {
  const { category, q } = req.query;
  if (!category) {
    return res.status(400).json({ message: 'Debe especificar una categoría' });
  }

  // Mapea categoría a SQL
  let sql, binds = { q: `%${q?.toLowerCase() || ''}%` };
  switch (category) {
    case 'Museo':
      sql = `SELECT id AS id,
                    nombre AS title,
                    'UBICACIÓN: ' || ubicacion || ',' || 'PROVINCIA: ' || provincia ||  ',' || 'DISTRITO: ' || distrito  ||  ',' || 'CORREO: ' || correo || ',' || 'TELÉFENO: ' || telefono  AS description
               FROM Museo
              WHERE LOWER(nombre) LIKE :q`;
      break;
    case 'Obra de Arte':
      sql = `SELECT oa.id AS id,
                    'Obra ' || oa.id AS title,
                    SUBSTR(oa.descripcion,1,100) AS description
               FROM Obra_Arte oa
              WHERE LOWER(oa.descripcion) LIKE :q`;
      break;
    case 'Empleado':
      sql = `SELECT cedula AS id,
                    nombre AS title,
                    cargo AS description
               FROM Empleado
              WHERE LOWER(nombre) LIKE :q`;
      break;
    case 'Restaurador':
      sql = `SELECT cedula AS id,
                    nombre AS title,
                    telefono AS description
               FROM Restaurador
              WHERE LOWER(nombre) LIKE :q`;
      break;
    case 'Artista':
      sql = `SELECT id AS id,
                    nombre AS title,
                    pais AS description
               FROM Artista
              WHERE LOWER(nombre) LIKE :q`;
      break;
    default:
      return res.status(400).json({ message: 'Categoría no válida' });
  }

  let conn;
  try {
    conn = await getConnection();
    const result = await conn.execute(sql, binds, { outFormat: oracledb.OUT_FORMAT_OBJECT });
    res.json(result.rows);
  } catch (err) {
    console.error('Search error:', err);
    res.status(500).json({ message: 'Error interno de búsqueda' });
  } finally {
    if (conn) await conn.close();
  }
}
