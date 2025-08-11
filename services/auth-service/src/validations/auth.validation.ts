import Joi from 'joi';
import { password } from './custom.validation';

const registerSchema = Joi.object().keys({
  name: Joi.string().min(3).max(30).required(),
  email: Joi.string().email().required(),
  password: Joi.string().custom(password, 'Password validation').required(),
  confirmPassword: Joi.string().valid(Joi.ref('password')).required()
}).with('password', 'confirmPassword');


const loginSchema = Joi.object().keys({
    email: Joi.string().email().required(),
    password: Joi.string().required()
});
export default {
    registerSchema,
    loginSchema
};
