import express from 'express';
import bodyParser from 'body-parser';
import paymentRoutes from './routes/paymentRoutes';
import { errorHandler } from '@bms/common';

export const app = express();
app.use(bodyParser.json());

app.use('/api/payments', paymentRoutes);

app.use(errorHandler);
