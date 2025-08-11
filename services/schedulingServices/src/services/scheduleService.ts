import bcrypt from 'bcrypt';
import { generateOtp, generateToken } from '../utils/tokenServices';
import logger from '@bms/common/src/utils/logger';
import {prisma} from '@bms/common/src/prisma/client';
import httpStatus from 'http-status';

import moment from 'moment';
