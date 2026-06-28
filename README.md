# santys-tours-api — Backend

API REST de Santy's Tours Barcelona. Desarrollado por Iván (DAM).

## Stack
- **Node.js** + **Express**
- **TypeScript**
- **MySQL** (local) / **AWS RDS** (producción)

## Endpoints MVP

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/api/experiences` | Listar todas las experiencias |
| GET | `/api/experiences/:slug` | Detalle de una experiencia |
| POST | `/api/bookings` | Crear una reserva |
| POST | `/api/payments/checkout` | Iniciar sesión de pago Stripe |
| POST | `/api/payments/webhook` | Webhook de Stripe |
| POST | `/api/contact` | Formulario de contacto |
| GET | `/health` | Health check |

## Inicio rápido

```bash
# Instalar dependencias
npm install

# Copiar variables de entorno
cp .env.example .env
# Editar .env con tus credenciales

# Crear la base de datos
mysql -u root -p < database/migrations/001_initial_schema.sql

# Cargar datos iniciales (8 experiencias)
mysql -u root -p santys_tours < database/seeds/001_initial_data.sql

# Arrancar en desarrollo
npm run dev
```

La API arranca en `http://localhost:4000`.

## Estructura

```
src/
├── routes/       # Definición de endpoints
├── controllers/  # Lógica de cada endpoint
├── models/       # Consultas a la base de datos
├── middlewares/  # Auth JWT, validación, errores
├── services/     # Stripe, S3, SES
├── config/       # Conexión MySQL
└── utils/        # Helpers
database/
├── migrations/   # Scripts SQL de creación de tablas
└── seeds/        # Datos iniciales
```

## Relación con el frontend

Este repo solo contiene la API. El frontend (repo `santys-tours-web`) consume esta API.
Debe estar corriendo en `http://localhost:4000` para que el frontend funcione en local.
