import mysql from 'mysql2/promise'
import dotenv from 'dotenv'

dotenv.config()

export const pool = mysql.createPool({
  host:     process.env.DB_HOST || 'localhost',
  port:     Number(process.env.DB_PORT) || 3306,
  database: process.env.DB_NAME || 'santys_tours',
  user:     process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
})

export async function testConnection() {
  try {
    const conn = await pool.getConnection()
    console.log('✅ Conexión a MySQL establecida')
    conn.release()
  } catch (err) {
    console.error('❌ Error conectando a MySQL:', err)
    process.exit(1)
  }
}
