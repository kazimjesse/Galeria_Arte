import { Router } from 'express';
import { createObra } from '../controllers/obra.controller.js';

const router = Router();

// POST /api/obra
router.post('/', createObra);

export default router;
