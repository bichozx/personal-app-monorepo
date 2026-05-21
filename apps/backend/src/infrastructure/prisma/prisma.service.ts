// apps/backend/src/prisma/prisma.service.ts

import { Injectable, OnModuleDestroy, OnModuleInit } from '@nestjs/common';

import { PrismaClient } from '../../../generated/prisma/client';

@Injectable()
export class PrismaService
  extends PrismaClient
  implements OnModuleInit, OnModuleDestroy
{
  // Se ejecuta automáticamente al levantar la aplicación de NestJS
  async onModuleInit() {
    await this.$connect();
  }

  // Se ejecuta automáticamente si el servidor se apaga de forma controlada

  async onModuleDestroy() {
    await this.$disconnect();
  }
}
