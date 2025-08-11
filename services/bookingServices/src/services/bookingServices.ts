import bcrypt from 'bcrypt';
import { generateOtp, generateToken } from '../utils/tokenServices';
import logger from '@bms/common/src/utils/logger';
import {prisma} from '@bms/common/src/prisma/client';
import httpStatus from 'http-status';

import moment from 'moment';

const searchTrips = async (source: string, destination: string, date: string) => {
  const startOfDay = new Date(date);
  const endOfDay = new Date(date);
  endOfDay.setHours(23, 59, 59, 999);

  return prisma.trip.findMany({
    where: {
      route: {
        source: { equals: source, mode: 'insensitive' },
        destination: { equals: destination, mode: 'insensitive' },
      },
      departure: {
        gte: startOfDay,
        lte: endOfDay,
      },
    },
    include: {
      bus: true,
      route: true,
      seatAvailabilities:{
         where: { status: 'AVAILABLE' },
        include: { seat: true }
      }
    }
  });
};

export default {
    searchTrips
}