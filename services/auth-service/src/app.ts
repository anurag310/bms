import express from 'express';
import bodyParser from 'body-parser';

import { errorHandler } from '@bms/common/src/middleware/errorHandler';
import { swaggerDocs } from './swagger';
import routes from './routes';

export const app = express();
app.use(bodyParser.json());

app.use('/v1', routes);

// global error handler
app.use(errorHandler);
