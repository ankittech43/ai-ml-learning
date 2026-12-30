import mysql from 'mysql2/promise'

export function createDbPool() {
  return mysql.createPool({ host: process.env.DB_HOST || 'localhost', port: Number(process.env.DB_PORT || 3306), database: process.env.DB_NAME || 'ai_learning_hub', user: process.env.DB_USER || 'root', password: process.env.DB_PASSWORD ?? 'password', waitForConnections: true, connectionLimit: 10, charset: 'utf8mb4' })
}

export async function checkDatabase() { const pool = createDbPool(); try { await pool.query('SELECT 1'); return true } catch { return false } finally { await pool.end() } }
