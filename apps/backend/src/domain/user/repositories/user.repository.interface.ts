// apps/backend/src/domain/user/repositories/user.repository.interface.ts

import { User } from '../../../../generated/prisma/client';

export interface IUserRepository {
  findByEmail(email: string): Promise<User | null>;
  create(user: Partial<User>): Promise<User>;
}
