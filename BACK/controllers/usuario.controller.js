import { getConnection } from '../config/db.js';

export async function getUsuarios(req, res) {
  try {
    const connection = await getConnection();
    const result = await connection.execute('SELECT * FROM USUARIO');
    console.log(result)

    res.json(result.rows);

    await connection.close();
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al obtener usuarios' });
  }
}
