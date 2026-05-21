import { AuthController } from '../../presentation/controllers/auth/auth.controller';
import { AuthService } from './auth.service';
import { JwtModule } from '@nestjs/jwt';
// apps/backend/src/auth/auth.module.ts
import { Module } from '@nestjs/common';
import { PrismaUserRepository } from '../../infrastructure/repositories/prisma-user.repository';

@Module({
  imports: [
    JwtModule.register({
      global: true,
      secret: process.env.JWT_SECRET || 'SUPER_SECRET_KEY_CHANGEME_2026',
      signOptions: { expiresIn: '1d' }, // El token expira en 1 día
    }),
  ],
  controllers: [AuthController],
  providers: [
    AuthService,
    // Vinculamos el token string de la interfaz con la clase real de Prisma
    {
      provide: 'IUserRepository',
      useClass: PrismaUserRepository,
    },
  ],
})
export class AuthModule {}
