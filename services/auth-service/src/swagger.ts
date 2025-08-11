// src/swagger.ts
import swaggerJsdoc from 'swagger-jsdoc';
import swaggerUi from 'swagger-ui-express';
import { Express } from 'express';

const options: swaggerJsdoc.Options = {
  definition: {
    openapi: '3.0.0',
    info: {
      title: 'Bus Management System - Auth Service',
      version: '1.0.0',
      description: 'API documentation for authentication service',
    },
    servers: [
      {
        url: 'http://localhost:4001', // change if different
      },
    ],
  },
  apis: ['./src/routes/*.ts'], // Location of your JSDoc comments
};

const swaggerSpec = swaggerJsdoc(options);

export const swaggerDocs = (app: Express, port: number) => {
  app.use('/api-docs', swaggerUi.serve, swaggerUi.setup(swaggerSpec));
  console.log(`📄 Swagger docs available at http://localhost:${port}/api-docs`);
};
