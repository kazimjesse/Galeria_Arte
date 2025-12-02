import { getConnection } from '../config/db.js';
import oracledb from 'oracledb';

export async function login(req, res) {
  // Datos recibidos del frontend
  const { correo, password } = req.body;
  console.log('Login intento:', correo, password);

  let connection;

  try {
    // 1. Obtener conexión
    connection = await getConnection();

    // 2. Ejecutar consulta con OUT_FORMAT correcto
    const result = await connection.execute(
      `SELECT * FROM Usuario WHERE correo = :correo`,
      [correo],
      { outFormat: oracledb.OUT_FORMAT_OBJECT }  // Usa la constante de oracledb
    );

    console.log('Resultado consulta:', result);
    console.log(password)

    // 3. Validar si encontró usuario
    if (result.rows.length === 0) {
      return res.status(401).json({ message: 'Usuario no encontrado' });
    }

    // 4. Comparar contraseñas (en claro, solo para ejemplo simple)
    const storedPassword = result.rows[0].PASSWORD; 
    console.log('Contraseña almacenada:', storedPassword);

    if (storedPassword !== password) {
      return res.status(401).json({ message: 'Contraseña incorrecta' });
    }

    // 5. Si todo bien, responder éxito
    res.json({ message: 'Login exitoso', usuario: result.rows[0] });
    console.log("login exitoso")

  } catch (error) {
    console.error('Error en login:', error);
    res.status(500).json({ message: 'Error interno del servidor' });
  } finally {
    // 6. Cerrar conexión si se abrió
    if (connection) {
      try {
        await connection.close();
      } catch (closeErr) {
        console.error('Error cerrando conexión:', closeErr);
      }
    }
  }
}
