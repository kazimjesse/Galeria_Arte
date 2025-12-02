import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';

import usuarioRoutes from './routes/usuario.routes.js'; 
import authRoutes from './routes/auth.routes.js'; 
import searchRoutes from './routes/search.routes.js';
import obraRoutes from './routes/obra.routes.js';
import dataRoutes from './routes/data.routes.js';
import museoRoutes from './routes/museo.routes.js';
import empleadoRoutes from './routes/empleado.routes.js';

dotenv.config();

const app = express();

app.use(cors());
app.use(express.json());

// ✅ Rutas API
app.use('/api/usuarios', usuarioRoutes);
app.use('/api/auth', authRoutes); 
app.use('/api/search', searchRoutes);
app.use('/api/obra', obraRoutes);
app.use('/api', dataRoutes);
app.use('/api/museo', museoRoutes);
app.use('/api/empleados', empleadoRoutes);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Servidor backend escuchando en http://localhost:${PORT}`);
});
