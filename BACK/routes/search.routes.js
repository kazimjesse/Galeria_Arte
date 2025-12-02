// routes/search.routes.js
import { Router } from 'express';
import { getById, search } from '../controllers/search.controller.js';
const router = Router();

// GET /api/search?category=Museo&q=algo
router.get('/', search);

router.get('/:category/:id', getById);

export default router;
