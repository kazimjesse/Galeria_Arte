import { Router } from 'express';
import { createMuseo } from '../controllers/museo.controller.js';

const router = Router();

router.post('/', createMuseo);

export default router;
