import bcrypt from 'bcrypt';
import { generateOtp, generateToken } from '../utils/tokenServices';
import { CreateUser, LoginDTO } from '../types/loginDTO';
import logger from '@bms/common/src/utils/logger';
import {prisma} from '@bms/common/src/prisma/client';
import httpStatus from 'http-status';
import { sendOtpEmail } from '../utils/emailServices';
import moment from 'moment';
const registerUser = async (data: CreateUser):Promise<any> => {
  // TODO: persist user to DB via prisma
  if(!data.email || !data.password || !data.name || !data.roleId) {
    logger.error('Email, password, name and roleId are required for registration');
    throw new Error('Email, password, name and roleId are required');
  }
  const { email, password, name, phone, roleId } = data;
  const existingUser = await prisma.user.findUnique({
    where: { email }
  });
  if(existingUser) {   
    logger.error('User already exists');
    throw new Error('User already exists');
  }
  const hashedPassword = await bcrypt.hash(password, 10);
  const newUser = await prisma.user.create({
    data: {
      email,
      password: hashedPassword,
      name,
      phone
    }
  });
  if(!newUser) {
    logger.error('Failed to create user');
    throw new Error('Failed to create user');
  }
  const userRole = await prisma.user_role.create({
    data: {
      userId: newUser.id,  
      roleId: roleId
    }
});
  return {
    status: httpStatus.OK,
    message: 'User registered successfully',
    data: {
      id: newUser.id,
      email: newUser.email,
      name: newUser.name,
      is_email_verified: newUser.isEmailVerified}
  }

};

const loginUser = async (dto: LoginDTO):Promise<any> => {
  if(!dto.email || !dto.password) {
    logger.error('Email and password are required for login');
    throw new Error('Email and password are required');
  }
  const { email, password } = dto;
  const checkUser = await prisma.user.findUnique({
    where: { email }
  });
  if(checkUser && !checkUser.isEmailVerified) {
    logger.error('Email not verified');
    throw new Error('Email not verified');
  }
  if(!checkUser) {
    logger.error('User not found');
    throw new Error('User not found');
  }
  const isPasswordValid = await bcrypt.compare(password, checkUser.password);
  if(!isPasswordValid) {
    logger.error('Invalid password');
    throw new Error('Invalid password');
  }
  const token = generateToken(checkUser.id);
  return {
    status: httpStatus.OK,
    message: 'User logged in successfully',
    data:{ token, user: { id: checkUser.id, email: checkUser.email}  
  }
}
};

const sendCode = async (email: string):Promise<any> =>{
  const checkUser = await prisma.user.findUnique({
    where:{
      email
    }
  });
  if(!checkUser){
    throw new Error('User is not found')
  }
  const otp = generateOtp();
  const expiresAt = moment().add(5, 'minutes').toDate();
  await sendOtpEmail(email, otp, expiresAt.toISOString());

  return { message: 'OTP sent successfully' };
}
export const verifyCode = async (email: string, otp: number) => {
  const userOtp = await prisma.otp.findFirst({
    where: { email, otp },
    orderBy: { createdAt: 'desc' }
  });

  if (!userOtp) {
    throw new Error('Invalid OTP');
  }

  if (moment().isAfter(userOtp.expiresAt)) {
    throw new Error('OTP has expired');
  }

  // Optionally: mark OTP as used
  await prisma.otp.update({
    where: { id: userOtp.id },
    data: { used: true }
  });

  return { message: 'OTP verified successfully' };
};

export default {
  registerUser,
  loginUser,
  sendCode,
  verifyCode
}