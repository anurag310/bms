import Joi, { CustomValidator } from "joi";

export const password: CustomValidator<string> = (value, helpers) => {
    if(value.length < 8) {
        return helpers.error("any.invalid");
    }
    if(!value.match(/[a-z]/)) {
        return helpers.error('Password must contain at least one lowercase letter');
    }
    if(!value.match(/[A-Z]/)) {
        return helpers.error('Password must contain at least one uppercase letter');
    }
    if(!value.match(/[0-9]/)) {
        return helpers.error('Password must contain at least one number');
    }
    if(!value.match(/[@$!%*?&]/)) {
        return helpers.error('Password must contain at least one special character');
    }
    return value;
};