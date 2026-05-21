// apps/backend/src/application/auth/dto/register.dto.ts

import { Role } from '../../../../generated/prisma/enums';

export class RegisterDto {
  email!: string;
  password!: string;
  name!: string;
  role?: Role;
  googleId?: string;
}
