# Personal App - Monorepo (Next.js & NestJS)

Este es un ecosistema empresarial fullstack desarrollado bajo una arquitectura de **Monorrepo** utilizando **pnpm Workspaces**. El proyecto está diseñado con un enfoque modular, escalable y de alta disponibilidad para la gestión integral de empleados, control de accesos y automatización de reportes corporativos.

## 🚀 Arquitectura y Tecnologías Core

El proyecto aprovecha las ventajas de un monorrepo para compartir tipados y centralizar la infraestructura:

- **Frontend (`apps/frontend`):** Desarrollado con **Next.js 16 (App Router)**, **React 19**, **Tailwind CSS v4** y **Zustand** para una gestión de estado global ligera y eficiente.
- **Backend (`apps/backend`):** Construido sobre **NestJS 11**, aplicando principios **SOLID**, inyección de dependencias y **Clean Architecture** para un mantenimiento óptimo.
- **Base de Datos y ORM:** **PostgreSQL 16** gestionado de forma nativa a través de **Prisma ORM (v7.8+)**, asegurando integridad referencial, migraciones tipadas y consultas de alto rendimiento.
- **Infraestructura Local:** Contenedores optimizados con **Docker** e imágenes basadas en Linux Alpine para minimizar el consumo de recursos.

---

## 📂 Estructura del Workspace

````text
personal-app-monorepo/
├── apps/
│   ├── backend/     # API de NestJS con Prisma y lógica de negocio
│   └── frontend/    # Interfaz de usuario con Next.js (App Router)
├── docker-compose.yml # Infraestructura local (PostgreSQL)
├── package.json     # Scripts globales de automatización
└── pnpm-workspace.yaml # Configuración del Workspace de pnpm

🛠️ Requisitos PreviosAsegúrate de tener instalado lo siguiente en tu entorno de desarrollo:Node.js (Versión v20+ recomendada)pnpm (Versión v10+)Docker & Docker Compose🏁 Pasos para Inicializar el Proyecto LocalmenteSigue estos sencillos pasos para clonar, configurar y ejecutar el ecosistema completo en tu máquina:1. Instalar dependencias globalesDesde la raíz del monorrepo, ejecuta el gestor de paquetes para indexar los subproyectos y enlazar las dependencias:Bashpnpm install
2. Levantar la Base de Datos (Docker)Enciende el contenedor de PostgreSQL en segundo plano. La persistencia de datos está configurada mediante volúmenes locales.Bashdocker-compose up -d
3. Configurar Variables de Entorno del BackendCrea un archivo .env dentro de la ruta apps/backend/.env con las siguientes credenciales de conexión:Fragmento de códigoDATABASE_URL="postgresql://postgres:local_secure_password_2026@localhost:5432/personal_app_db?schema=public"
4. Sincronizar y Ejecutar Migraciones de PrismaAplica el esquema de la base de datos relacional (users, employees, documents) en tu contenedor local de PostgreSQL:Bashcd apps/backend
pnpm exec prisma migrate dev
cd ../..
💻 Comandos de DesarrolloPara facilitar el flujo de trabajo, todos los comandos críticos se pueden lanzar directamente desde la raíz del monorrepo:ComandoDescripciónpnpm devLevanta en simultáneo el Frontend (Puerto 3001) y el Backend (Puerto 3000) en modo desarrollo con Hot-Reload.pnpm dev:backendLevanta exclusivamente la API de NestJS.pnpm dev:frontendLevanta exclusivamente el cliente Next.js.pnpm buildCompila ambas aplicaciones generando los builds de producción optimizados.🔒 Próximos Hitos del Proyecto[ ] Implementación de Módulo de Autenticación Híbrida (JWT + Google OAuth).[ ] CRUD Avanzado de Empleados con control de accesos basado en roles (RBAC).[ ] Integración de tareas automáticas con Node-cron para la generación y compresión de archivos Word/ZIP.
---


¡Claro que sí, Juan Camilo! Es una excelente práctica mantener el README.md actualizado a medida que la arquitectura va creciendo. De esta forma, si un reclutador o un líder técnico revisa tu repositorio, verá de inmediato que estás aplicando Inversión de Dependencias, estructurando módulos globales y separando responsabilidades en la autenticación, lo cual grita "Senior" por todos lados.Aquí tienes la versión actualizada del README.md para la raíz de tu monorrepo:README.md (Actualizado con Módulo Prisma, Users y Auth)Markdown# Personal App - Monorepo (Next.js & NestJS)

Este es un ecosistema empresarial fullstack diseñado bajo una arquitectura de **Monorrepo** utilizando **pnpm Workspaces**. El proyecto está enfocado en la solución de problemas de negocio reales de Recursos Humanos (RRHH): gestión integral del ciclo de vida del personal (procesos de ingreso y retiro) de cualquier rango jerárquico (operativos, administrativos y alta gerencia), así como la automatización en la generación de contratos y documentos legales de egreso.

## 🚀 Arquitectura y Tecnologías Core

El proyecto aprovecha las ventajas de un monorrepo para compartir tipados y centralizar la infraestructura:

* **Frontend (`apps/frontend`):** Desarrollado con **Next.js 16 (App Router)**, **React 19**, **Tailwind CSS v4** y **Zustand** para una gestión de estado global ligera y eficiente.
* **Backend (`apps/backend`):** Construido sobre **NestJS 11**, aplicando principios **SOLID**, inyección de dependencias y **Clean Architecture** para un mantenimiento óptimo.
* **Base de Datos y ORM:** **PostgreSQL 16** gestionado de forma nativa a través de **Prisma ORM (v7.8+)**, asegurando integridad referencial, histórico de contratos, auditoría de retiros y consultas altamente tipadas.
* **Infraestructura Local:** Contenedores optimizados con **Docker** e imágenes basadas en Linux Alpine para minimizar el consumo de recursos.

---

## 📂 Estructura del Workspace

```text
personal-app-monorepo/
├── apps/
│   ├── backend/
│   │   ├── prisma/
│   │   │   ├── migrations/   # Historial de versiones de la Base de Datos
│   │   │   └── schema.prisma # Modelado relacional (Users, Employees, Contracts, Documents)
│   │   └── src/
│   │       ├── prisma/       # PrismaModule & PrismaService (Conexión Global e Inyección)
│   │       ├── users/        # UsersModule (Capa de datos e interacción con BD para usuarios)
│   │       └── auth/         # AuthModule (Controladores y servicios de login, JWT y Bcrypt)
│   └── frontend/             # Interfaz de usuario con Next.js (App Router)
├── docker-compose.yml         # Infraestructura local (PostgreSQL)
├── package.json               # Scripts globales de automatización
└── pnpm-workspace.yaml         # Configuración del Workspace de pnpm
📊 Modelado de Datos Avanzado (RRHH)A diferencia de las arquitecturas planas de datos, este sistema utiliza un diseño estrictamente relacional para soportar reglas de negocio complejas:User: Administradores y personal de RRHH que gestionan la plataforma.Employee: Datos personales maestros del trabajador (inmutables).Contract: Historial laboral completo del empleado. Permite que una persona tenga múltiples contratos a lo largo del tiempo, manejando cambios de cargo (desde operativo hasta gerencia), salarios con precisión exacta (Decimal) y estados de ingreso/retiro.Document: Registro de auditoría y almacenamiento de los archivos .docx/.pdf generados (Contratos, Certificados, Liquidaciones).🛠️ Requisitos PreviosAsegúrate de tener instalado lo siguiente en tu entorno de desarrollo:Node.js (Versión v20+ recomendada)pnpm (Versión v10+)Docker & Docker Compose🏁 Pasos para Inicializar el Proyecto LocalmenteSigue estos sencillos pasos para clonar, configurar y ejecutar el ecosistema completo en tu máquina:1. Instalar dependencias globalesDesde la raíz del monorrepo, ejecuta el gestor de paquetes para indexar los subproyectos y enlazar las dependencias:Bashpnpm install
2. Levantar la Base de Datos (Docker)Enciende el contenedor de PostgreSQL en segundo plano. La persistencia de datos está configurada mediante volúmenes locales.Bashdocker-compose up -d
3. Configurar Variables de Entorno del BackendCrea un archivo .env dentro de la ruta apps/backend/.env con las siguientes credenciales de conexión:Fragmento de códigoDATABASE_URL="postgresql://postgres:local_secure_password_2026@localhost:5432/personal_app_db?schema=public"
4. Sincronizar y Ejecutar Migraciones de PrismaAplica el esquema de la base de datos relacional en tu contenedor local de PostgreSQL:Bashcd apps/backend
pnpm exec prisma migrate dev
cd ../..
💻 Comandos de DesarrolloPara facilitar el flujo de trabajo, todos los comandos críticos se pueden lanzar directamente desde la raíz del monorrepo:ComandoDescripciónpnpm devLevanta en simultáneo el Frontend (Puerto 3001) y el Backend (Puerto 3000) en modo desarrollo con Hot-Reload.pnpm dev:backendLevanta exclusivamente la API de NestJS.pnpm dev:frontendLevanta exclusivamente el cliente Next.js.pnpm buildCompila ambas aplicaciones generando los builds de producción optimizados.🔒 Próximos Hitos del Proyecto[ ] Implementación de Lógica de Autenticación Híbrida (register y login con encriptación de hash mediante bcrypt).[ ] Creación de Guardianes (AuthGuards) para proteger las rutas privadas de la API mediante JWT.[ ] Desarrollo del CRUD Avanzado de Empleados y asignación dinámica de contratos laborales.[ ] Integración de Docxtemplater y Node-cron para la automatización de la generación de documentos masivos.
---

Ya tienes tu documentación impecable. Ahora que confirmamos que la estructura relacional
````

src
│
├── 📁 application
│ │
│ ├── 📁 auth
│ │ ├── 📁 dto
│ │ │ ├── 📄 login.dto.ts
│ │ │ └── 📄 register.dto.ts
│ │ ├── 📁 use-cases
│ │ │ ├── 📄 login.use-case.ts
│ │ │ └── 📄 register.use-case.ts
│ │ └── 📄 auth.module.ts
│ │
│ ├── 📁 employee
│ │ ├── 📁 dto
│ │ ├── 📁 use-cases
│ │ └── 📄 employee.module.ts
│ │
│ ├── 📁 contract
│ │ ├── 📁 dto
│ │ ├── 📁 use-cases
│ │ └── 📄 contract.module.ts
│ │
│ ├── 📁 document
│ │ ├── 📁 dto
│ │ ├── 📁 use-cases
│ │ └── 📄 document.module.ts
│ │
│ ├── 📁 template
│ │ ├── 📁 dto
│ │ ├── 📁 use-cases
│ │ └── 📄 template.module.ts
│ │
│ └── 📁 offboarding
│ ├── 📁 dto
│ ├── 📁 use-cases
│ └── 📄 offboarding.module.ts
│
├── 📁 domain
│ │
│ ├── 📁 user
│ │ ├── 📁 entities
│ │ ├── 📁 repositories
│ │ │ └── 📄 user.repository.ts
│ │ └── 📁 value-objects
│ │
│ ├── 📁 employee
│ │ ├── 📁 entities
│ │ ├── 📁 repositories
│ │ └── 📁 value-objects
│ │
│ ├── 📁 contract
│ │ ├── 📁 entities
│ │ ├── 📁 repositories
│ │ └── 📁 value-objects
│ │
│ ├── 📁 document
│ │ ├── 📁 entities
│ │ ├── 📁 repositories
│ │ └── 📁 value-objects
│ │
│ ├── 📁 template
│ │ ├── 📁 entities
│ │ └── 📁 repositories
│ │
│ └── 📁 offboarding
│ ├── 📁 entities
│ └── 📁 repositories
│
├── 📁 infrastructure
│ │
│ ├── 📁 prisma
│ │ ├── 📄 prisma.module.ts
│ │ └── 📄 prisma.service.ts
│ │
│ ├── 📁 repositories
│ │ ├── 📁 user
│ │ │ └── 📄 prisma-user.repository.ts
│ │ │
│ │ ├── 📁 employee
│ │ │ └── 📄 prisma-employee.repository.ts
│ │ │
│ │ ├── 📁 contract
│ │ │ └── 📄 prisma-contract.repository.ts
│ │ │
│ │ ├── 📁 document
│ │ │ └── 📄 prisma-document.repository.ts
│ │ │
│ │ ├── 📁 template
│ │ │ └── 📄 prisma-template.repository.ts
│ │ │
│ │ └── 📁 offboarding
│ │ └── 📄 prisma-offboarding.repository.ts
│ │
│ ├── 📁 auth
│ │ ├── 📄 jwt.strategy.ts
│ │ ├── 📄 jwt-auth.guard.ts
│ │ ├── 📄 roles.guard.ts
│ │ └── 📄 password-hash.service.ts
│ │
│ ├── 📁 pdf
│ │ ├── 📄 pdf.service.ts
│ │ ├── 📄 contract-pdf.service.ts
│ │ └── 📄 termination-pdf.service.ts
│ │
│ ├── 📁 storage
│ │ ├── 📄 storage.service.ts
│ │ └── 📄 local-storage.service.ts
│ │
│ └── 📁 config
│ ├── 📄 env.validation.ts
│ └── 📄 configuration.ts
│
├── 📁 presentation
│ │
│ ├── 📁 controllers
│ │ ├── 📁 auth
│ │ │ └── 📄 auth.controller.ts
│ │ │
│ │ ├── 📁 employee
│ │ │ └── 📄 employee.controller.ts
│ │ │
│ │ ├── 📁 contract
│ │ │ └── 📄 contract.controller.ts
│ │ │
│ │ ├── 📁 document
│ │ │ └── 📄 document.controller.ts
│ │ │
│ │ ├── 📁 template
│ │ │ └── 📄 template.controller.ts
│ │ │
│ │ └── 📁 offboarding
│ │ └── 📄 offboarding.controller.ts
│ │
│ ├── 📁 guards
│ ├── 📁 filters
│ ├── 📁 interceptors
│ └── 📁 pipes
│
├── 📁 shared
│ ├── 📁 constants
│ ├── 📁 decorators
│ ├── 📁 enums
│ ├── 📁 exceptions
│ ├── 📁 interfaces
│ ├── 📁 types
│ └── 📁 utils
│
├── 📄 app.module.ts
└── 📄 main.ts
