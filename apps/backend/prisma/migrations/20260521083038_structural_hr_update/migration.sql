/*
  Warnings:

  - You are about to drop the column `fileType` on the `documents` table. All the data in the column will be lost.
  - You are about to drop the column `department` on the `employees` table. All the data in the column will be lost.
  - You are about to drop the column `hireDate` on the `employees` table. All the data in the column will be lost.
  - You are about to drop the column `isActive` on the `employees` table. All the data in the column will be lost.
  - You are about to drop the column `position` on the `employees` table. All the data in the column will be lost.
  - You are about to drop the column `salary` on the `employees` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[documentNumber]` on the table `employees` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `documentType` to the `documents` table without a default value. This is not possible if the table is not empty.
  - Added the required column `birthDate` to the `employees` table without a default value. This is not possible if the table is not empty.
  - Added the required column `documentNumber` to the `employees` table without a default value. This is not possible if the table is not empty.
  - Added the required column `documentType` to the `employees` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "ContractStatus" AS ENUM ('ACTIVO', 'FINALIZADO', 'PENDIENTE_INGRESO');

-- CreateEnum
CREATE TYPE "SeparationReason" AS ENUM ('RENUNCIA_VOLUNTARIA', 'DESPIDO_JUSTA_CAUSA', 'DESPIDO_SIN_JUSTA_CAUSA', 'FIN_CONTRATO_TERMINO_FIJO', 'JUBILACION');

-- AlterTable
ALTER TABLE "documents" DROP COLUMN "fileType",
ADD COLUMN     "documentType" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "employees" DROP COLUMN "department",
DROP COLUMN "hireDate",
DROP COLUMN "isActive",
DROP COLUMN "position",
DROP COLUMN "salary",
ADD COLUMN     "birthDate" TIMESTAMP(3) NOT NULL,
ADD COLUMN     "documentNumber" TEXT NOT NULL,
ADD COLUMN     "documentType" TEXT NOT NULL;

-- CreateTable
CREATE TABLE "contracts" (
    "id" TEXT NOT NULL,
    "position" TEXT NOT NULL,
    "department" TEXT NOT NULL,
    "salary" DECIMAL(10,2) NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3),
    "status" "ContractStatus" NOT NULL DEFAULT 'ACTIVO',
    "separationReason" "SeparationReason",
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "employeeId" TEXT NOT NULL,

    CONSTRAINT "contracts_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "employees_documentNumber_key" ON "employees"("documentNumber");

-- AddForeignKey
ALTER TABLE "contracts" ADD CONSTRAINT "contracts_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES "employees"("id") ON DELETE CASCADE ON UPDATE CASCADE;
