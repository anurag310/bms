export interface LoginDTO {
  email: string;
    password: string;
}
export interface CreateUser {
  email: string;
  password: string;
  name: string;
  phone?: string;
  roleId: number;
}