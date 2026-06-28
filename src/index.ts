import express from 'express'
import cors from 'cors'
import helmet from 'helmet'
import dotenv from 'dotenv'
import { experienceRoutes } from './routes/experiences'
import { bookingRoutes } from './routes/bookings'
import { paymentRoutes } from './routes/payments'
import { contactRoutes } from './routes/contact'

dotenv.config()

const app = express()
const PORT = process.env.API_PORT || 4000

// ─── Middlewares ───────────────────────────────────────────────────────────────
app.use(helmet())
app.use(cors({ origin: process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3000' }))

// Stripe webhook necesita raw body — ANTES de express.json()
app.use('/api/payments/webhook', express.raw({ type: 'application/json' }))
app.use(express.json())

// ─── Rutas ────────────────────────────────────────────────────────────────────
app.use('/api/experiences', experienceRoutes)
app.use('/api/bookings', bookingRoutes)
app.use('/api/payments', paymentRoutes)
app.use('/api/contact', contactRoutes)

// ─── Health check ─────────────────────────────────────────────────────────────
app.get('/health', (_req, res) => {
  res.json({ status: 'ok', timestamp: new Date().toISOString() })
})

// ─── Error handler ────────────────────────────────────────────────────────────
app.use((err: Error, _req: express.Request, res: express.Response, _next: express.NextFunction) => {
  console.error(err.stack)
  res.status(500).json({ error: 'Error interno del servidor' })
})

app.listen(PORT, () => {
  console.log(`🚀 API corriendo en http://localhost:${PORT}`)
})
