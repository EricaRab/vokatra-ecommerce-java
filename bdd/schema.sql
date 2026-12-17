-- ============================================================================
--  Vokatra.mg — schéma PostgreSQL
--  Base : vokatra (à créer avant d'exécuter ce script)
--  Testé avec PostgreSQL 18
-- ============================================================================

DROP TABLE IF EXISTS kart CASCADE;
DROP TABLE IF EXISTS product_info CASCADE;
DROP TABLE IF EXISTS product CASCADE;
DROP TABLE IF EXISTS category CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS facts CASCADE;

-- ----------------------------------------------------------------------------
-- Utilisateurs
-- ----------------------------------------------------------------------------
CREATE TABLE users (
    id_user     SERIAL PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    gender      VARCHAR(10)  NOT NULL,
    birthdate   DATE         NOT NULL,
    user_name   VARCHAR(50)  NOT NULL UNIQUE,
    mail        VARCHAR(120) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    phone       VARCHAR(30)  NOT NULL,
    address     VARCHAR(255) NOT NULL,
    state       INT          NOT NULL DEFAULT 0 CHECK (state IN (0, 1)),
    CONSTRAINT chk_users_gender CHECK (gender IN ('f', 'm'))
);

-- ----------------------------------------------------------------------------
-- Catégories (fruits, légumes, légumineuses, oléagineux)
-- ----------------------------------------------------------------------------
CREATE TABLE category (
    id_category   SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

-- ----------------------------------------------------------------------------
-- Produits
-- ----------------------------------------------------------------------------
CREATE TABLE product (
    id_product   SERIAL PRIMARY KEY,
    id_category  INT          NOT NULL REFERENCES category (id_category),
    product_name VARCHAR(255) NOT NULL,
    price        REAL         NOT NULL CHECK (price > 0),
    picture      VARCHAR(512) NOT NULL,
    stock        INT          NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE INDEX idx_product_category ON product (id_category);
CREATE INDEX idx_product_name     ON product (product_name);

-- ----------------------------------------------------------------------------
-- Informations nutritionnelles
-- ----------------------------------------------------------------------------
CREATE TABLE product_info (
    id_info     SERIAL PRIMARY KEY,
    id_product  INT          NOT NULL UNIQUE REFERENCES product (id_product) ON DELETE CASCADE,
    description VARCHAR(500) NOT NULL,
    calories    REAL,
    cholesterol REAL         NOT NULL DEFAULT 0,
    protein     REAL         NOT NULL DEFAULT 0
);

-- ----------------------------------------------------------------------------
-- Panier / commandes
--   state = 0 : panier en cours
--   state = 1 : commande validée
-- ----------------------------------------------------------------------------
CREATE TABLE kart (
    id_kart           SERIAL PRIMARY KEY,
    product_id        INT   NOT NULL REFERENCES product (id_product),
    quantity          INT   NOT NULL CHECK (quantity > 0),
    product_price     REAL  NOT NULL,
    id_user           INT   NOT NULL REFERENCES users (id_user) ON DELETE CASCADE,
    total_price       REAL  NOT NULL,
    order_date        DATE  NOT NULL DEFAULT CURRENT_DATE,
    state             INT   NOT NULL DEFAULT 0 CHECK (state IN (0, 1)),
    delivery_address  VARCHAR(255),
    delivery_date     DATE,
    payment_method    VARCHAR(30),
    payment_reference VARCHAR(40),
    payment_status    VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (payment_status IN ('pending', 'simulated'))
);

CREATE INDEX idx_kart_user_state ON kart (id_user, state);
CREATE INDEX idx_kart_reference  ON kart (payment_reference);

-- ----------------------------------------------------------------------------
-- « Le saviez-vous ? » (page de recherche)
-- ----------------------------------------------------------------------------
CREATE TABLE facts (
    id_fact SERIAL PRIMARY KEY,
    facts   VARCHAR(500) NOT NULL
);
