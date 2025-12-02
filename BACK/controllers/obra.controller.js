import { getConnection } from '../config/db.js';
import oracledb from 'oracledb';

export async function createObra(req, res) {
    console.log('Payload createObra:', req.body);
  const {
    anio,
    origen,
    descripcion,
    material,
    estilo,
    id_artista,
    subTipo,      // 'PINTURA' | 'ESCULTURA' | 'ESTATUA' | 'OTRO'
    datoSub,      // soporte | alturaPeso | tecnicaColor | comentario
    restaurador, // cedula restaurador
    exhibicion   // codigo exhibición
  } = req.body;

  let conn;
  try {
    conn = await getConnection();
    // Llamamos al procedimiento según subTipo
    switch(subTipo) {
      case 'PINTURA':
        await conn.execute(
          `exec insertar_pintura(:anio, :origen, :descripcion, :material, :estilo, :id_artista, :soporte);`,
          { anio, origen, descripcion, material, estilo, id_artista, soporte: datoSub }
        );
        break;
      case 'ESCULTURA':
        await conn.execute(
          `exec insertar_escultura(:anio, :origen, :descripcion, :material, :estilo, :id_artista, :altura, :peso); END;`,
          { anio, origen, descripcion, material, estilo, id_artista,
            altura: datoSub.altura, peso: datoSub.peso }
        );
        break;
      case 'ESTATUA':
        await conn.execute(
          `BEGIN insertar_estatua(:anio, :origen, :descripcion, :material, :estilo, :id_artista, :tecnica, :color); END;`,
          { anio, origen, descripcion, material, estilo, id_artista,
            tecnica: datoSub.tecnica, color: datoSub.color }
        );
        break;
      case 'OTRO':
        await conn.execute(
          `BEGIN insertar_obra_otro(:anio, :origen, :descripcion, :material, :estilo, :id_artista, :comentario); END;`,
          { anio, origen, descripcion, material, estilo, id_artista, comentario: datoSub }
        );
        break;
      default:
        return res.status(400).json({ message: 'Sub‑tipo inválido' });
    }

    // Asociar a restaurador
    await conn.execute(
      `exec insertar_arte_restaurador(:id_obra, :cedula, :fecha);`,
      { id_obra: { dir: oracledb.BIND_INOUT, type: oracledb.NUMBER }, cedula: restaurador, fecha: new Date() }
    );

    // Asociar a exhibición
    await conn.execute(
      `exec insertar_arte_exhibicion(:id_obra, :codigo);`,
      { id_obra: { dir: oracledb.BIND_INOUT, type: oracledb.NUMBER }, codigo: exhibicion }
    );

    await conn.commit();
    res.json({ message: 'Obra creada correctamente' });
  } catch (err) {
    console.error('createObra error:', err);
    res.status(500).json({ message: 'Error al crear obra' });
  } finally {
    if (conn) await conn.close();
  }
}
