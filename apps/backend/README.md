<p align="center">
  <a href="http://nestjs.com/" target="blank"><img src="https://nestjs.com/img/logo-small.svg" width="120" alt="Nest Logo" /></a>
</p>

[circleci-image]: https://img.shields.io/circleci/build/github/nestjs/nest/master?token=abc123def456
[circleci-url]: https://circleci.com/gh/nestjs/nest

# Personal App - Monorepo (Next.js & NestJS)

Este es un ecosistema empresarial fullstack desarrollado bajo una arquitectura de **Monorrepo** utilizando **pnpm Workspaces**. El proyecto está diseñado con un enfoque modular, escalable y de alta disponibilidad para la gestión integral de empleados, control de accesos y automatización de reportes corporativos.

## Arquitectura y Tecnologías Core

El proyecto aprovecha las ventajas de un monorrepo para compartir tipados y centralizar la infraestructura:

- **Frontend (`apps/frontend`):** Desarrollado con **Next.js 16 (App Router)**, **React 19**, **Tailwind CSS v4** y **Zustand** para una gestión de estado global ligera y eficiente.
- **Backend (`apps/backend`):** Construido sobre **NestJS 11**, aplicando principios **SOLID**, inyección de dependencias y **Clean Architecture** para un mantenimiento óptimo.
- **Base de Datos y ORM:** **PostgreSQL 16** gestionado de forma nativa a través de **Prisma ORM (v7.8+)**, asegurando integridad referencial, migraciones tipadas y consultas de alto rendimiento.
- **Infraestructura Local:** Contenedores optimizados con **Docker** e imágenes basadas en Linux Alpine para minimizar el consumo de recursos.

---

## 📂 Estructura del Workspace

```text
personal-app-monorepo/
├── apps/
│   ├── backend/     # API de NestJS con Prisma y lógica de negocio
│   └── frontend/    # Interfaz de usuario con Next.js (App Router)
├── docker-compose.yml # Infraestructura local (PostgreSQL)
├── package.json     # Scripts globales de automatización
└── pnpm-workspace.yaml # Configuración del Workspace de pnpm
```
