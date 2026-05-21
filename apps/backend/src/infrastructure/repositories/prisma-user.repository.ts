import { IUserRepository } from '../../domain/user/repositories/user.repository.interface';
// apps/backend/src/infrastructure/repositories/prisma-user.repository.ts
import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import { User } from '../../../generated/prisma/client';

@Injectable()
export class PrismaUserRepository implements IUserRepository {
  constructor(private prisma: PrismaService) {}

  async findByEmail(email: string): Promise<User | null> {
    return this.prisma.user.findUnique({
      where: { email },
    });
  }

  async create(user: Partial<User>): Promise<User> {
    return this.prisma.user.create({
      data: {
        email: user.email!,
        password: user.password,
        name: user.name!,
        role: user.role,
        googleId: user.googleId,
      },
    });
  }
}
