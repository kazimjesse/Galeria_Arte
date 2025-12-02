import { Router } from 'express';
import { createEmpleado, listMuseos } from '../controllers/empleado.controller.js';

const router = Router();

// GET /api/empleados/museos  → para poblar el select de museos
router.get('/museos', listMuseos);

// POST /api/empleados  → crea empleado + teléfonos
router.post('/', createEmpleado);

export default router;
