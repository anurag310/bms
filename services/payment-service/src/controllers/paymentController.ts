import { Request, Response } from 'express';

export const makePayment = async (req: Request, res: Response) => {
  // Placeholder: call to real payment gateway
  res.status(200).json({ status: 'charged', transactionId: 'txn_123' });
};
