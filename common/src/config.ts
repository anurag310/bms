import dotenv from 'dotenv';
import path from 'path';

dotenv.config({ path: path.resolve(__dirname, '../../.env') });

export const config = {
  port: process.env.PORT || '3000',
  jwtSecret: process.env.JWT_SECRET || 'change_me',
  databaseUrl: process.env.DATABASE_URL || '',
  env: process.env.NODE_ENV || 'development',
  sendGrid: process.env.SENDGRID_API_KEY,
  fromEmail: process.env.fromEmail
};
