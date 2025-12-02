import { Router } from 'express';
import {
  listRestauradores,
  listExhibiciones,
  listArtistas,
  createRestaurador,
  createArtista
} from '../controllers/data.controller.js';

const router = Router();

// GETs existentes...
router.get('/restauradores', listRestauradores);
router.get('/exhibiciones', listExhibiciones);
router.get('/artistas', listArtistas);

// POST para creación
router.post('/restauradores', createRestaurador);
router.post('/artistas',     createArtista);

export default router;
