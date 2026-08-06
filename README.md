# santys-tours-api — Backend

API REST de **Brisora Experience** (Barcelona). Desarrollado por Iván (DAM).

> Nombre de carpeta/repo heredado del nombre provisional del proyecto; pendiente de renombrar. La marca pública es **Brisora Experience**.

## Estado actual

**Esqueleto.** Rutas, controladores, migración y seed creados; la lógica de negocio está en TODO y solo `/health` está implementado. El frontend funciona hoy con datos mock, sin depender de esta API. La integración real arranca cuando la API esté operativa.

## Stack
- **Node.js** + **Express**
- **TypeScript**
- **MySQL** — local en desarrollo; **MySQL en la propia EC2 para el MVP**, migración a **AWS RDS** en una fase posterior *(decisión 2026-07-29)*

## Endpoints MVP

| Método | Ruta | Descripción | Estado |
|--------|------|-------------|--------|
| GET | `/health` | Health check | ✅ Implementado |
| GET | `/api/experiences` | Listar todas las experiencias | ⬜ Esqueleto |
| GET | `/api/experiences/:slug` | Detalle de una experiencia | ⬜ Esqueleto |
| POST | `/api/bookings` | Crear una reserva | ⬜ Esqueleto |
| POST | `/api/payments/checkout` | Iniciar sesión de pago Stripe | ⬜ Esqueleto |
| POST | `/api/payments/webhook` | Webhook de Stripe | ⬜ Esqueleto |
| POST | `/api/contact` | Formulario de contacto | ⬜ Esqueleto |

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

> Los siete precios simples del seed se actualizaron el 04-ago-2026 (`0c37ea5`). El Yacht **sigue a 120 € en el seed** porque el modelo SQL solo representa un precio por experiencia y todavía no modela sus dos franjas; debe coordinarse con Iván antes de implementar catálogo y reservas.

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

Este repo solo contiene la API. El frontend (`santys-tours-web`) la consumirá exclusivamente a través de los endpoints de la tabla anterior. Mientras la API siga en esqueleto, el frontend arranca igualmente usando sus datos mock.
