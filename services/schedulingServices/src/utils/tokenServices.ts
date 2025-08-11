import {config} from '@bms/common/src/config';

import jwt from 'jsonwebtoken';
import moment from "moment";
const JWT_SECRET = config.jwtSecret;
export const generateToken = (userId: number): any => {
    const expiresAt = moment().add(1, 'hour').unix(); 
  const token = jwt.sign(
    {
      sub: userId,
      exp: expiresAt, // JWT standard expiry
    },
    JWT_SECRET
  );

  return {
    token,
    expiresAt: moment.unix(expiresAt).format(),
  };
    }

  export const generateOtp = () => {
  const otp = Math.floor(1000 + Math.random() * 9000); 
  return otp;
};

