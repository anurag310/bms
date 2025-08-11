import { Request, Response } from 'express';
import authService from '../services/authService';
import httpStatus from 'http-status';
const { registerUser, loginUser, sendCode: sendCodeService,verifyCode: verifyCodeService } = authService;
// Import your logger, adjust the path as needed

export const register = async (req: Request, res: Response) => {
  const user = await registerUser(req.body);
  res.status(201).json(user);
};

export const login = async (req: Request, res: Response) => {
  const {email, password} = req.body;
  const result = await loginUser({ email, password });
  res.status(200).json({ token: await loginUser({ email, password }) });
};

export const sendCode = async(req:any,res:any)=>{
  const {email } = req.body;
  const result = await sendCodeService(email);
  res.status(httpStatus.OK).json(result);
}

export const verifyCode = async (req: Request, res: Response) => {

    const { email, otp } = req.body;
    const result = await verifyCodeService(email, otp);
   res.status(httpStatus.OK).json(result);

}