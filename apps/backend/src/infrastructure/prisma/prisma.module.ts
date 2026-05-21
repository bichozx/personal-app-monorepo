// apps/backend/src/prisma/prisma.module.ts

import { Global, Module } from '@nestjs/common';

import { PrismaService } from './prisma.service';

@Global() // Convierte el módulo en global para todo el ecosistema del backend
@Module({
  providers: [PrismaService],
  exports: [PrismaService], // Exportarlo es vital para que otros servicios lo inyecten
})
export class PrismaModule {}
