import sgMail from '@sendgrid/mail';
import { config } from '@bms/common/src/config';
import logger from '@bms/common/src/utils/logger';
import dotenv from 'dotenv'
// Ensure API key is set from config
const sendGridKey = config.sendGrid || process.env.SENDGRID_API_KEY;
if (!sendGridKey) {
  throw new Error('SENDGRID_API_KEY is missing in environment variables');
}

sgMail.setApiKey(sendGridKey);

export const sendOtpEmail = async (to: string, otp: number, expiresAt: string) => {
  const fromEmail = '3519204@terii.in.';
  console.log("from",fromEmail)
  if (!fromEmail) {
    throw new Error('FROM_EMAIL is missing in environment variables');
  }

  const msg = {
    to,
    from: fromEmail, // must be verified in SendGrid dashboard
    subject: 'Your OTP Code',
    text: `Your OTP is ${otp}. It will expire in ${expiresAt}.`,
    html: `<p>Your OTP is <strong>${otp}</strong>. It will expire in ${expiresAt}.</p>`,
  };
  console.log('mssg',msg)
  try {
    await sgMail.send(msg);
    logger.info(`OTP email sent to ${to}`);
  } catch (error) {
    logger.error('Error sending OTP email', error);
    throw error;
  }
};
