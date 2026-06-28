-- ============================================================
-- Santy's Tours Barcelona — Schema inicial MVP
-- Versión 0.1 | Junio 2026
-- ============================================================

CREATE DATABASE IF NOT EXISTS santys_tours
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE santys_tours;

-- ─── PARTNERS ────────────────────────────────────────────────
CREATE TABLE partners (
  id               INT AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(150)   NOT NULL,
  email            VARCHAR(150)   NOT NULL UNIQUE,
  phone            VARCHAR(20),
  commission_type  ENUM('fixed', 'percentage') NOT NULL DEFAULT 'fixed',
  commission_value DECIMAL(8,2)   NOT NULL DEFAULT 20.00,
  is_active        BOOLEAN        NOT NULL DEFAULT TRUE,
  created_at       TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,
  updated_at       TIMESTAMP      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ─── CATEGORÍAS ──────────────────────────────────────────────
CREATE TABLE categories (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  slug       VARCHAR(100) NOT NULL UNIQUE,
  name_es    VARCHAR(150) NOT NULL,
  name_en    VARCHAR(150) NOT NULL,
  name_it    VARCHAR(150) NOT NULL,
  icon       VARCHAR(50)
);

-- ─── EXPERIENCIAS ────────────────────────────────────────────
CREATE TABLE experiences (
  id                  INT AUTO_INCREMENT PRIMARY KEY,
  partner_id          INT            NOT NULL,
  category_id         INT            NOT NULL,
  slug                VARCHAR(200)   NOT NULL UNIQUE,
  title_es            VARCHAR(200)   NOT NULL,
  title_en            VARCHAR(200)   NOT NULL,
  title_it            VARCHAR(200),
  description_es      TEXT           NOT NULL,
  description_en      TEXT           NOT NULL,
  description_it      TEXT,
  short_desc_es       VARCHAR(300),
  short_desc_en       VARCHAR(300),
  price               DECIMAL(8,2)   NOT NULL,
  duration_minutes    INT            NOT NULL,
  max_participants    INT            NOT NULL DEFAULT 20,
  languages           JSON           NOT NULL DEFAULT '["es","en"]',
  meeting_point       VARCHAR(300),
  is_active           BOOLEAN        NOT NULL DEFAULT TRUE,
  rating              DECIMAL(3,2)   DEFAULT 0.00,
  review_count        INT            DEFAULT 0,
  created_at          TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,
  updated_at          TIMESTAMP      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  FOREIGN KEY (partner_id)   REFERENCES partners(id),
  FOREIGN KEY (category_id)  REFERENCES categories(id)
);

-- ─── IMÁGENES DE EXPERIENCIAS ────────────────────────────────
CREATE TABLE experience_images (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  experience_id INT          NOT NULL,
  url           VARCHAR(500) NOT NULL,  -- URL S3/CloudFront
  is_cover      BOOLEAN      DEFAULT FALSE,
  sort_order    INT          DEFAULT 0,
  FOREIGN KEY (experience_id) REFERENCES experiences(id) ON DELETE CASCADE
);

-- ─── CLIENTES ────────────────────────────────────────────────
CREATE TABLE customers (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(150)  NOT NULL,
  email      VARCHAR(150)  NOT NULL UNIQUE,
  whatsapp   VARCHAR(20),
  created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ─── RESERVAS ────────────────────────────────────────────────
CREATE TABLE bookings (
  id                  INT AUTO_INCREMENT PRIMARY KEY,
  booking_ref         VARCHAR(20)    NOT NULL UNIQUE,  -- ej: ST-2026-001
  experience_id       INT            NOT NULL,
  customer_id         INT            NOT NULL,
  booking_date        DATE           NOT NULL,
  participants        INT            NOT NULL DEFAULT 1,
  total_amount        DECIMAL(8,2)   NOT NULL,
  commission_amount   DECIMAL(8,2)   NOT NULL,         -- 20€ fijos
  status              ENUM('pending','confirmed','cancelled','completed','refunded')
                      NOT NULL DEFAULT 'pending',
  payment_status      ENUM('pending','paid','failed','refunded')
                      NOT NULL DEFAULT 'pending',
  stripe_payment_id   VARCHAR(200),
  stripe_session_id   VARCHAR(200),
  notes               TEXT,
  created_at          TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,
  updated_at          TIMESTAMP      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  FOREIGN KEY (experience_id) REFERENCES experiences(id),
  FOREIGN KEY (customer_id)   REFERENCES customers(id)
);

-- ─── REVIEWS ─────────────────────────────────────────────────
CREATE TABLE reviews (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  experience_id INT          NOT NULL,
  booking_id    INT          NOT NULL UNIQUE,
  rating        TINYINT      NOT NULL CHECK (rating BETWEEN 1 AND 5),
  comment       TEXT,
  is_visible    BOOLEAN      DEFAULT TRUE,
  created_at    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (experience_id) REFERENCES experiences(id),
  FOREIGN KEY (booking_id)    REFERENCES bookings(id)
);

-- ─── ÍNDICES ─────────────────────────────────────────────────
CREATE INDEX idx_experiences_slug       ON experiences(slug);
CREATE INDEX idx_experiences_active     ON experiences(is_active);
CREATE INDEX idx_bookings_ref           ON bookings(booking_ref);
CREATE INDEX idx_bookings_status        ON bookings(status);
CREATE INDEX idx_bookings_date          ON bookings(booking_date);
CREATE INDEX idx_customers_email        ON customers(email);
