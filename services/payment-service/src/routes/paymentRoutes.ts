import { Router } from 'express';
import { makePayment } from '../controllers/paymentController';

const router = Router();

router.post('/charge', makePayment);

export default router;
