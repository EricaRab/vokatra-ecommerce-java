[🇫🇷 Français](README.md) | **🇬🇧 English**

# Vokatra.mg — Online shop for Malagasy agricultural products (Java/JSP & PostgreSQL)

> A **second-year university (L2)** project (Java/JSP + PostgreSQL), **taken over and improved**:
> an e-commerce website for local agricultural products aimed at Antananarivo residents. It includes a
> catalogue of fruits, vegetables, pulses and oilseeds, search, nutrition fact sheets, customer
> accounts, a cart, checkout with delivery details, **simulated** mobile payment (Orange Money /
> MVola) and order history.

<p align="center">
  <img src="docs/screenshots/00-apercu.png" alt="Vokatra.mg home page" width="900">
</p>

<p align="center">
  <img alt="Java" src="https://img.shields.io/badge/Java-17%2B%20(tested%2021)-ED8B00?logo=openjdk&logoColor=white">
  <img alt="JSP / Servlets" src="https://img.shields.io/badge/JSP%20%2F%20Servlets-4.0-6DB33F">
  <img alt="Apache Tomcat" src="https://img.shields.io/badge/Apache%20Tomcat-9.0-F8DC75?logo=apachetomcat&logoColor=black">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-18-4169E1?logo=postgresql&logoColor=white">
  <img alt="JUnit tests" src="https://img.shields.io/badge/tests-19%20JUnit%20%2B%2051%20HTTP-2ea44f">
  <img alt="License" src="https://img.shields.io/badge/license-MIT-blue">
  <img alt="Interface" src="https://img.shields.io/badge/interface-English-6b7280">
</p>

---

## Table of contents

- [About the project](#about-the-project)
- [What was improved](#what-was-improved)
- [Application preview](#application-preview)
- [Features](#features)
- [Business rules and edge cases](#business-rules-and-edge-cases)
- [Tech stack](#tech-stack)
- [Architecture and diagrams](#architecture-and-diagrams)
- [Database](#database)
- [Installation](#installation)
- [Demo account](#demo-account)
- [Tests and checks](#tests-and-checks)
- [Available scripts](#available-scripts)
- [Project structure](#project-structure)
- [Security](#security)
- [Known limitations and next steps](#known-limitations-and-next-steps)
- [License](#license)

---

## About the project

**Vokatra.mg** is a **second-year university (L2)** project built with Java/JSP and PostgreSQL. It was
**taken over, fixed, secured, restructured and tested** to provide a complete shopping journey:

- encourage local agricultural consumption and reduce imports;
- showcase products grouped into **fruits**, **vegetables**, **pulses** and **oilseeds**;
- provide nutrition information for part of the catalogue;
- let customers create an account, manage a cart, place an order with a delivery address and date,
  use a **simulated** mobile payment, and view an order confirmation and order history.

The **original design and visual identity are preserved**: Vokatra.mg logo, orange `#f07f3e`,
green `#5dad56`, plum `#2e1122`, dark backgrounds and light cards. The site targets **desktop and
tablet screens** (from 768 px wide); the phone layout is not supported yet.

> **Interface language**: the website labels are in English (original choice kept). Documentation is
> available in French and English.

---

## What was improved

| Before | After |
| --- | --- |
| Passwords stored in plain text | Salted **PBKDF2-HMAC-SHA256** hashing (120,000 iterations); plain-text values are rejected |
| Forms without CSRF protection | Session **CSRF token**, `_csrf` field on every mutating form, server-side validation and rotation on login |
| String-concatenated SQL queries | Parameterised **`PreparedStatement`** everywhere |
| Price accepted from the browser | Price **read back from the database** through `INSERT … SELECT`; quantities clamped to 1–20 |
| Stock displayed but never decremented | Stock checked on add and checkout, **transactional decrement** with row locking |
| Delivery address and date not persisted | Address, date, payment method, reference and status **saved in the database** |
| No order history | **Confirmation** and **history** pages (`orders.jsp`), with orders scoped to the customer |
| Missing “oilseeds” category | New **`oleagineux`** category with 5 products and 5 nutrition fact sheets |
| No automated tests | **19 JUnit 5 tests** + **51 HTTP end-to-end checks** |
| Fixed 1366 px layout | Proportional scaling from **768 to 1366 px** and **centring** above 1366 px |
| Remote images with no fallback | Local fallback image `pictures/placeholder-product.svg` when a photo fails to load |
| Legacy 500 errors on missing sessions | Clean redirects to login or home |

---

## Application preview

| Home (1366 px) | Fruit category |
| :---: | :---: |
| ![Home](docs/screenshots/01-accueil.png) | ![Fruit category](docs/screenshots/02-categorie-fruits.png) |
| **Search** | **Nutrition fact sheet** |
| ![Search](docs/screenshots/03-recherche.png) | ![Product information](docs/screenshots/04-fiche-produit.png) |
| **Login** | **Registration — step 1** |
| ![Login](docs/screenshots/05-connexion.png) | ![Registration](docs/screenshots/06-inscription.png) |
| **Oilseeds category** | **Cart** |
| ![Oilseeds](docs/screenshots/10-categorie-oleagineux.png) | ![Cart](docs/screenshots/07-panier.png) |
| **Delivery and simulated payment** | **Order confirmed** |
| ![Payment](docs/screenshots/08-paiement.png) | ![Confirmation](docs/screenshots/11-commande-confirmee.png) |
| **Order history** | **Profile** |
| ![Order history](docs/screenshots/12-historique-commandes.png) | ![Profile](docs/screenshots/09-profil.png) |

Screenshots were generated with headless Chrome against the deployed site, at 1366 px wide (the design
reference width).

---

## Features

### Visitor
- **Home page**: hero banner, presentation sections, category access and footer.
- **Categories**: product lists (`fruits.jsp`, `vegetables.jsp`, `leguminous.jsp`, `oilseeds.jsp`)
  with photo, name, price in **MGA / kg**, quantity field and add-to-cart button.
- **Search**: search form on list pages and a dedicated `search.jsp` page, case-insensitive
  (`ILIKE`) results, dedicated message when nothing matches.
- **Nutrition fact sheet** (`product_info.jsp`): description, calories, cholesterol and protein when
  a sheet exists; explicit message otherwise.
- **“Did you know?”** section with 3 facts displayed on the search page.
- **Two-step registration**: step 1 (username, email, confirmed password), step 2 (first name, last
  name, address, birth date, gender, phone).
- **Login / logout**: demo account or newly created account.

### Signed-in customer
- **Profile** (`Profil.jsp`): personal and delivery information, link to orders, CSRF-protected POST
  logout.
- **Cart** (`viewKart.jsp`):
  - add a product with quantity 1–20 when signed in and the product is in stock;
  - remove a line (`remove.jsp`) and clear the cart (`removeAll.jsp`) through CSRF-protected POST;
  - total recalculated from the database (`SUM(total_price)`), amounts formatted without needless
    decimals.
- **Checkout**: delivery/payment page (`check_out.jsp`) with address, delivery date and **Orange
  Money** or **MVola** choice; transactional validation (`validate_order.jsp`).
- **Confirmation** (`order_confirmation.jsp`): order reference, delivery details, simulated payment,
  lines and total.
- **History** (`orders.jsp`): customer's validated orders grouped by reference, with address,
  delivery date, payment method and line details.
- **Page protection**: cart, profile, checkout, order history and registration step 2 redirect
  unauthenticated visitors cleanly.

### Delivered catalogue

| Category | Products | Price (MGA / kg) |
| --- | ---: | --- |
| Fruits (`fruit`) | 25 | 2,000 to 12,000 |
| Vegetables (`vegetable`) | 24 | 1,900 to 3,600 |
| Pulses (`legumineuse`) | 5 | 2,800 to 3,500 |
| Oilseeds (`oleagineux`) | 5 | 3,500 to 12,000 |
| **Total** | **59** | 1,900 to 12,000 |

The demo dataset contains **20 nutrition fact sheets** and **3 facts**.

---

## Business rules and edge cases

| Topic | Implemented behaviour | Where |
| --- | --- | --- |
| **Protected access** | Check for `session.getAttribute("user_id")` at the top of JSPs, redirect to `Connect.jsp` or `index.jsp?etat=2` | `viewKart.jsp`, `Profil.jsp`, `check_out.jsp`, `orders.jsp`, `order_confirmation.jsp`, `addKart.jsp`, `remove*.jsp`, `validate_order.jsp` |
| **Active cart vs validated order** | Single `kart` table with `state = 0` (cart) or `state = 1` (order); deletion and totals only target `state = 0` | `Kart.java`, `bdd/schema.sql` |
| **Tampered price** | Price is never read from the request: `INSERT … SELECT price FROM product WHERE id_product = ? AND stock >= ?` | `Kart.add_kart`, `addKart.jsp` |
| **Quantities** | Clamped to 1–20 server-side; `CHECK (quantity > 0)` in the database | `addKart.jsp`, `bdd/schema.sql` |
| **Insufficient stock on add** | Rejected when stock is lower than requested quantity; redirect with `error=stock` | `Kart.add_kart`, `addKart.jsp` |
| **Insufficient stock on checkout** | Checks **cumulative stock per product**; transaction rolled back and cart kept when insufficient | `Kart.validate_order` |
| **Concurrency** | Locks cart and product rows (`FOR UPDATE`); decrement and cart update happen in the same transaction | `Kart.validate_order` |
| **Delivery** | Address required (max 255 characters), valid date not in the past | `Kart.validate_order`, `check_out.jsp` |
| **Mobile payment** | Only `Orange Money` and `MVola` are accepted; **simulated** payment with no real API call | `Kart.java`, `validate_order.jsp` |
| **Order reference** | Format `VOK-YYYYMMDD-XXXXXX` (6 random hex characters) | `Kart.generateReference` |
| **Confirmation / history** | Redirect to `order_confirmation.jsp?ref=…`; queries scoped by `id_user` and reference | `validate_order.jsp`, `Orders.java` |
| **Search** | Parameterised `ILIKE '%term%'`; empty term → 0 result; HTML escaping on output | `Product.java`, `search_result.jsp`, `Html.escape` |
| **Invalid product page** | Non-numeric or unknown id → redirect to search; missing fact sheet → dedicated message | `product_info.jsp`, `Product_info.java` |
| **Two-step registration** | Step 1 data carried through escaped hidden fields; direct access to step 2 is redirected; database uniqueness on `user_name` / `mail` | `inscription_step1.jsp`, `inscription_step2.jsp`, `bdd/schema.sql` |
| **Passwords** | PBKDF2 hash on registration, verification on login; plain-text passwords are never accepted | `PasswordUtil.java`, `Users.java` |
| **Login attempts** | 5 consecutive failures block the session for 15 minutes | `LoginThrottle.java`, `Traitement.jsp` |
| **CSRF** | Session token validated on every mutating POST and rotated after login | `Csrf.java`, JSP forms |
| **Remote images** | External URLs (Pexels, Wikimedia Commons, etc.) with local fallback `placeholder-product.svg` | JSPs, `webapp/pictures/` |

---

## Tech stack

| Layer | Technology |
| --- | --- |
| Language | **Java 17+** (compiled with Temurin JDK 21, `--release 17` target) |
| Web | **JSP 2.3 / Servlets 4.0** (`javax.servlet`), no framework |
| Application server | **Apache Tomcat 9.0.125** (⚠️ Tomcat 10+ uses `jakarta.*` and is not compatible as is) |
| Database | **PostgreSQL 18.6** (compatible with 14+) |
| Data access | JDBC + **PostgreSQL 42.7.14** driver (`webapp/WEB-INF/lib/`) |
| Front-end | JSP + CSS3 + light JavaScript (`responsive.js`, password checks/confirmation) |
| Build / deployment | PowerShell scripts (`build.ps1`, `run.ps1`, `db-init.ps1`) + `psql` |
| Tests | **JUnit 5** (JUnit Platform Console 1.10.2) + `smoke-test.ps1` (HTTP) |

> No Maven/Gradle and no `npm install`: only the JDK, Tomcat 9, PostgreSQL and PowerShell are
> required.

---

## Architecture and diagrams

### Overview

```mermaid
flowchart LR
    subgraph Browser["Browser (desktop / tablet ≥ 768 px)"]
        UI["JSP pages<br/>HTML + CSS + JS"]
    end

    subgraph Tomcat["Apache Tomcat 9 (/vokatra)"]
        JSP["JSP<br/>catalogue, search, cart, checkout, profile…"]
        CLS["src/product<br/>Connect · Users · PasswordUtil · Csrf · LoginThrottle<br/>Product · Product_info · Kart · Orders · Facts · Html"]
    end

    DB[("PostgreSQL<br/>vokatra database")]

    UI <--> JSP
    JSP --> CLS
    CLS -->|"JDBC PreparedStatement"| DB
```

### Data model

```mermaid
erDiagram
    USERS ||--o{ KART : "owns"
    CATEGORY ||--o{ PRODUCT : "classifies"
    PRODUCT ||--o{ KART : "is added"
    PRODUCT ||--o| PRODUCT_INFO : "fact sheet"

    USERS {
        serial id_user PK
        varchar first_name
        varchar last_name
        varchar gender "f or m"
        date birthdate
        varchar user_name UK
        varchar mail UK
        varchar password "PBKDF2"
        varchar phone
        varchar address
        int state "0 or 1"
    }
    CATEGORY {
        serial id_category PK
        varchar category_name UK "fruit, vegetable, legumineuse, oleagineux"
    }
    PRODUCT {
        serial id_product PK
        int id_category FK
        varchar product_name
        real price "CHECK > 0"
        varchar picture
        int stock "CHECK >= 0"
    }
    PRODUCT_INFO {
        serial id_info PK
        int id_product FK "UNIQUE"
        varchar description
        real calories
        real cholesterol
        real protein
    }
    KART {
        serial id_kart PK
        int product_id FK
        int quantity "CHECK > 0"
        real product_price
        int id_user FK
        real total_price
        date order_date
        int state "0 cart / 1 order"
        varchar delivery_address
        date delivery_date
        varchar payment_method
        varchar payment_reference
        varchar payment_status "pending or simulated"
    }
    FACTS {
        serial id_fact PK
        varchar facts
    }
```

### Use cases

```mermaid
flowchart LR
    V(["Visitor"])
    C(["Signed-in customer"])

    V --> UC1["Browse home page and categories"]
    V --> UC2["Search for a product"]
    V --> UC3["Read a nutrition fact sheet"]
    V --> UC4["Create an account (2 steps)"]
    V --> UC5["Sign in"]
    V --> UC6["Add to cart (redirects to login)"]

    C --> UC7["View profile"]
    C --> UC8["Manage cart<br/>add, remove, clear"]
    C --> UC9["Enter delivery details and simulated payment"]
    C --> UC10["Validate order"]
    C --> UC11["View confirmation and order history"]
    C --> UC12["Sign out"]
```

### Sequence — cart and checkout

```mermaid
sequenceDiagram
    actor C as Signed-in customer
    participant L as Product list
    participant A as addKart.jsp
    participant K as Kart.java
    participant P as check_out.jsp / validate_order.jsp
    participant DB as PostgreSQL

    C->>L: quantity + cart button
    L->>A: POST id_product, qtt, _csrf
    A->>A: check session + CSRF
    A->>K: add_kart(id_product, qtt, id_client)
    K->>DB: INSERT … SELECT price FROM product WHERE stock >= ?
    A-->>C: redirect to viewKart.jsp
    C->>P: GET check_out.jsp
    P->>C: address, date, Orange Money / MVola form + _csrf
    C->>P: POST validate_order.jsp
    P->>P: check session + CSRF
    P->>K: validate_order(id_client, address, date, payment)
    K->>DB: BEGIN · SELECT … FOR UPDATE
    alt insufficient cumulative stock
        K->>DB: ROLLBACK
        K-->>P: error message
        P-->>C: back to checkout, cart kept
    else sufficient stock
        K->>DB: UPDATE product SET stock = stock - quantity
        K->>DB: UPDATE kart SET state = 1, delivery, payment, reference
        K->>DB: COMMIT
        P-->>C: redirect to order_confirmation.jsp?ref=…
    end
    C->>P: GET orders.jsp
    P->>DB: customer's state = 1 orders
```

---

## Database

Scripts: [`bdd/schema.sql`](bdd/schema.sql) (tables, constraints, indexes) then
[`bdd/data.sql`](bdd/data.sql) (demo data). The schema can be reset: it starts with
`DROP TABLE IF EXISTS … CASCADE`.

### Tables

| Table | Purpose | Main columns |
| --- | --- | --- |
| `users` | Customer accounts | `id_user`, names, gender (`f`/`m`), birth date, unique `user_name` and `mail`, `password` (PBKDF2), phone, address, `state` |
| `category` | Categories | `id_category`, unique `category_name` (`fruit`, `vegetable`, `legumineuse`, `oleagineux`) |
| `product` | Products | `id_product`, `id_category` (FK), `product_name`, `price > 0`, `picture`, `stock >= 0`; indexes on category and name |
| `product_info` | Nutrition fact sheets | `id_info`, `id_product` (unique FK, `ON DELETE CASCADE`), description, calories, cholesterol, protein |
| `kart` | Cart and orders | cart lines (`state = 0`) and validated orders (`state = 1`), frozen prices, delivery, payment, reference; indexes on `(id_user, state)` and `payment_reference` |
| `facts` | Facts | `id_fact`, `facts` |

### Modelling choices

- **A single `kart` table** for the current cart and validated orders: validation moves rows from
  `state = 0` to `state = 1` and stores delivery/payment data in the same transaction.
- **Frozen prices** when adding to cart and when ordering (`product_price`, `total_price`), always
  derived from `product.price`.
- **Integrity**: foreign keys, unique constraints (`user_name`, `mail`, `category_name`, product
  uniqueness for fact sheets) and `CHECK` constraints on quantities, price, stock, gender, states and
  payment status.
- **Simulated payment**: `payment_method` is `Orange Money` or `MVola`, `payment_reference` is the
  `VOK-…` reference, and `payment_status` becomes `simulated` after validation.
- **Demo dataset**: 4 categories, 59 products, 20 nutrition fact sheets, 3 facts and the
  `johndoe@gmail.com / john1` account with an already hashed password.
- **Images**: `picture` URLs point to remote hosts; an Internet connection is needed to display them,
  with local fallback to `pictures/placeholder-product.svg`.

---

## Installation

### Prerequisites

- **JDK 17 or newer** (tested with Eclipse Temurin **21.0.12.1**) with `javac` and `jar`.
- **Apache Tomcat 9.x** (tested with **9.0.125**) — Tomcat 10/11 is not compatible (`javax.servlet`).
- **PostgreSQL 14+** (tested with **18.6**) and the `psql` client.
- PostgreSQL JDBC driver **42.7.14** is bundled in `webapp/WEB-INF/lib/`.
- PowerShell (Windows) for the scripts; `psql`/`git` commands also work on Linux/macOS.
- Internet access for **remote images** and, on the first run of `test.ps1`, to download the JUnit jar
  into `tools/test-lib/` (ignored by Git).

### 1. Clone the project

```powershell
git clone https://github.com/EricaRab/vokatra-ecommerce-java.git
cd vokatra-ecommerce-java
```

### 2. Create the database and load data

```powershell
$env:PGPASSWORD = "root"      # password for the postgres user
.\scripts\db-init.ps1
```

Or manually:

```bash
createdb -U postgres vokatra
psql -U postgres -d vokatra -v ON_ERROR_STOP=1 -f bdd/schema.sql
psql -U postgres -d vokatra -v ON_ERROR_STOP=1 -f bdd/data.sql
```

> ⚠️ `bdd/schema.sql` starts with `DROP TABLE IF EXISTS … CASCADE`: `db-init.ps1` **resets** an
> existing `vokatra` database. Development use only.

`db-init.ps1` options: `-Database`, `-DbUser`, `-DbHost`, `-Port`, `-Psql`.

Expected result: 59 products, 20 nutrition fact sheets, 3 facts and 1 demo user.

### 3. Configure the database connection

`src/product/Connect.java` first reads environment variables (or Java system properties), with these
defaults:

| Variable | Default value |
| --- | --- |
| `VOKATRA_DB_URL` | `jdbc:postgresql://localhost:5432/vokatra` |
| `VOKATRA_DB_USER` | `postgres` |
| `VOKATRA_DB_PASSWORD` | `root` |

For another server or password, set these variables in Tomcat's environment (`setenv.bat` or Windows
service environment variables) **before** starting Tomcat:

```powershell
$env:VOKATRA_DB_URL = "jdbc:postgresql://localhost:5432/vokatra"
$env:VOKATRA_DB_USER = "postgres"
$env:VOKATRA_DB_PASSWORD = "your_password"
```

### 4. Compile and build the WAR

```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21"     # or -JdkHome on the script
.\scripts\build.ps1
```

The script compiles `src/product/*.java` with a Java 17 target into `WEB-INF/classes`, bundles the
PostgreSQL JDBC driver and produces **`build/vokatra.war`**. Options: `-JdkHome`, `-JdbcJar`,
`-ServletApiJar`.

### 5. Deploy and start

```powershell
$env:CATALINA_HOME = "C:\apache-tomcat-9.0.125"
.\scripts\run.ps1
```

`run.ps1` builds if needed, copies `build/vokatra.war` to `%CATALINA_HOME%\webapps\vokatra.war` and
starts Tomcat. Options: `-SkipBuild`, `-TomcatHome`, `-JdkHome`. If Tomcat is already running, the WAR
is redeployed automatically.

Then open: **<http://localhost:8080/vokatra/>**

---

## Demo account

Inserted by `bdd/data.sql` with a password already hashed using PBKDF2:

| Email | Password | Profile |
| --- | --- | --- |
| `johndoe@gmail.com` | `john1` | John Doe (`doe`), demo account |

Accounts created through **Create Account** automatically store a hashed password.

---

## Tests and checks

### JUnit 5 tests

```powershell
.\scripts\test.ps1
```

The script builds the project if needed, downloads the JUnit Platform Console jar into
`tools/test-lib/` on the first run, compiles `tests/` and runs the tests. Expected result:

```text
[        19 tests found           ]
[        19 tests successful      ]
[         0 tests failed          ]
```

Coverage:

- `PasswordUtilTest`: PBKDF2 format, unique salt, rejection of plain-text or malformed passwords;
- `HtmlTest`: HTML/XSS escaping and price formatting;
- `CsrfTest`: token generation, stability, validation and rotation;
- `LoginThrottleTest`: lockout after 5 failures, reset and window expiry;
- `CatalogIntegrationTest`: 4 categories, 5 oilseeds with fact sheets, `banana` search, price read
  from the database and rejection of a plain-text stored password; these tests are automatically
  skipped when PostgreSQL is unreachable.

Options: `-SkipBuild`, `-JdkHome`, `-JunitJar`, `-JunitVersion`.

### End-to-end HTTP checks

```powershell
.\scripts\smoke-test.ps1 -Psql "C:\Program Files\PostgreSQL\18\bin\psql.exe"
```

Prerequisite: Tomcat is running on `/vokatra` and the demo database is loaded. The script signs in
with the demo account and checks **51 assertions**:

- 13 public pages return HTTP 200 without a 500 error;
- case-insensitive search, short term, no-result case, `peanut`, nutrition fact sheets and oilseeds
  category;
- redirects for protected pages and registration step 2;
- login refused without a CSRF token or with a wrong password, successful login and token rotation;
- cart: invalid CSRF token refused, add with price read from database, remove and clear;
- checkout refused when cumulative stock is insufficient, transaction rolled back and stock unchanged;
- valid order: confirmation, `VOK-…` reference, delivery and payment saved, order history;
- stock decremented by 2 in the database, order rows in `state = 1`, cart emptied;
- logout and renewed cart protection.

Observed result:

```text
Résultat : 51 réussite(s), 0 échec(s).
```

> The script creates a test order and decrements stock: run `.\scripts\db-init.ps1` again to restore
> the initial demo dataset.

Options: `-BaseUrl "http://localhost:8080/vokatra"`, `-Psql <path>`. The script exits with code `1`
on failure (CI-friendly). Without `psql`, stock checks are skipped with an informational message.

### Checks performed

- Loaded `bdd/schema.sql` and `bdd/data.sql` into PostgreSQL 18.6 (`ON_ERROR_STOP=1`).
- Compiled with JDK 21 (`--release 17`), deployed the WAR on Tomcat 9.0.125, ran smoke test 51/51 and
  JUnit tests 19/19.
- Checked responsive rendering in headless Chrome at **768, 1024, 1366 and 1920 px**: no horizontal
  overflow, proportional scaling then centred design.
- Regenerated screenshots from the deployed site (including oilseeds, confirmation and order
  history).

---

## Available scripts

| Script | Purpose | Examples |
| --- | --- | --- |
| `scripts/db-init.ps1` | Creates the database if needed, then loads `schema.sql` and `data.sql` (resets tables) | `.\scripts\db-init.ps1 -DbUser postgres` |
| `scripts/build.ps1` | Compiles Java sources, bundles the JDBC driver and produces `build/vokatra.war` | `.\scripts\build.ps1 -JdkHome "C:\Program Files\Java\jdk-21"` |
| `scripts/run.ps1` | Builds if needed, copies the WAR into Tomcat and starts Tomcat 9 | `.\scripts\run.ps1 -TomcatHome "C:\apache-tomcat-9.0.125"` |
| `scripts/test.ps1` | Compiles and runs the 19 JUnit 5 tests | `.\scripts\test.ps1 -SkipBuild` |
| `scripts/smoke-test.ps1` | 51 end-to-end HTTP assertions (CSRF, cart, checkout, stock, order history) | `.\scripts\smoke-test.ps1` |

Scripts are saved as UTF-8 with BOM so they work with both Windows PowerShell 5.1 and PowerShell 7.

---

## Project structure

```text
vokatra-ecommerce-java/
├── bdd/
│   ├── schema.sql                 # Tables, keys, indexes, constraints (PostgreSQL 18)
│   └── data.sql                   # Demo account, categories, 59 products, 20 fact sheets, 3 facts
├── docs/
│   ├── design/                    # Logos, variations and brand visuals
│   └── screenshots/               # Screenshots used in the READMEs
├── scripts/
│   ├── build.ps1                  # Compilation + WAR
│   ├── run.ps1                    # Tomcat 9 deployment
│   ├── db-init.ps1                # Database creation + schema + data
│   ├── test.ps1                   # JUnit 5 tests
│   └── smoke-test.ps1             # HTTP checks (51 assertions)
├── src/product/
│   ├── Connect.java               # JDBC connection (environment variables)
│   ├── Users.java                 # Accounts: registration, login, profile
│   ├── PasswordUtil.java          # PBKDF2-HMAC-SHA256 (hashing + verification)
│   ├── Csrf.java                  # Session CSRF tokens
│   ├── LoginThrottle.java         # Login attempt throttling
│   ├── Product.java               # Products, categories, search, stock
│   ├── Product_info.java          # Nutrition fact sheet
│   ├── Kart.java                  # Cart and transactional checkout
│   ├── Orders.java                # Order history and details
│   ├── OrderLine.java             # Enriched order line
│   ├── OrderResult.java           # Checkout result
│   ├── Facts.java                 # “Did you know?” facts
│   ├── Category.java              # Category model
│   └── Html.java                  # HTML escaping + price formatting
├── tests/product/
│   ├── PasswordUtilTest.java      # PBKDF2 hashing and verification
│   ├── HtmlTest.java              # Escaping and formatting
│   ├── CsrfTest.java              # CSRF tokens
│   ├── LoginThrottleTest.java     # Failure lockout
│   ├── CatalogIntegrationTest.java# Catalogue integration (PostgreSQL)
│   └── FakeSession.java           # Simulated HTTP session for tests
├── webapp/
│   ├── index.jsp, fruits.jsp, vegetables.jsp, leguminous.jsp, oilseeds.jsp
│   ├── search.jsp, search_result.jsp, product_info.jsp
│   ├── Connect.jsp, Traitement.jsp, logOut.jsp, verification_connection.jsp
│   ├── inscription_step1.jsp, inscription_step2.jsp, Profil.jsp
│   ├── addKart.jsp, traitement_kart.jsp, viewKart.jsp, remove.jsp, removeAll.jsp
│   ├── check_out.jsp, validate_order.jsp, order_confirmation.jsp, orders.jsp
│   ├── menu.jsp, categories.jsp, popUpConnect.html
│   ├── *.css                      # Per-screen styles + responsive.css
│   ├── responsive.js              # Scaling for 768–1366 px
│   ├── pictures/, skins/          # Logos, icons, fallback image
│   └── WEB-INF/
│       ├── web.xml                # Descriptor (welcome file, 30 min session)
│       ├── lib/postgresql-42.7.14.jar
│       └── classes/               # Compiled classes (generated, ignored by Git)
├── tools/                         # Local Tomcat and JUnit jar (ignored by Git)
├── build/                         # WAR and test classes (ignored by Git)
├── .gitignore
├── LICENSE
├── README.md                      # French documentation
└── README.en.md                   # English documentation
```

---

## Security

- **Passwords**: PBKDF2-HMAC-SHA256, random 128-bit salt, 120,000 iterations, constant-time
  comparison (`MessageDigest.isEqual`). Plain-text passwords and unknown formats are rejected.
- **CSRF**: 256-bit random token stored in session and included in every mutating form; server-side
  validation on POST and rotation on login; failure redirects without any mutation.
- **Login**: limit of 5 consecutive failures per session for 15 minutes; session id rotation
  (`request.changeSessionId()`) after successful authentication.
- **SQL**: all database access uses parameterised `PreparedStatement` queries.
- **Cart and checkout**: price read from database, bounded quantities, stock check, `FOR UPDATE`
  locking and atomic transaction; order queries are always scoped by `id_user`.
- **XSS**: HTML escaping (`Html.escape`) for search terms, names, addresses, references and hidden
  field values.
- **Sessions**: attribute presence checked before casting, redirects instead of 500 errors; logout
  calls `session.invalidate()`.
- **Input validation**: required fields, gender restricted to `f`/`m`, numeric ids checked, delivery
  address and date validated, payment methods restricted to an allow-list.
- **Configuration**: PostgreSQL credentials overridable through environment variables; no
  deployment-specific secrets are committed.

### Remaining security limitations (accepted, academic project)

- **Simulated payment**: no real transaction and no call to Orange Money / MVola APIs.
- **Plain HTTP**: local deployment configures neither HTTPS nor `Secure` cookies.
- **No roles**: every signed-in account accesses the same pages; no admin interface.
- **Per-session throttling**: failed login counters live in the session, not in a shared table across
  browsers.
- **Password policy**: only a minimum length is enforced in the HTML form.

---

## Known limitations and next steps

- **Phone (< 768 px)**: not supported yet; the site remains usable with horizontal scrolling.
- **Remote images**: catalogue photos depend on Internet access; the local fallback avoids broken
  images but does not replace real photos.
- **Mobile payment**: simulation only; real integration would require a merchant account and an API.
- **Search**: substring `ILIKE` search, with no full-text index or advanced filters.
- **Server**: Tomcat 9 required (`javax.servlet`); moving to Tomcat 10/11 would require migrating to
  `jakarta.servlet`.
- **Internationalisation**: English-only interface; labels could be extracted into resource bundles.

---

## License

Released under the [MIT](LICENSE) license. Copyright (c) 2026 **RABENARIVO Erica**.

The **Vokatra.mg** logo, design, visual identity and brand assets belong to **RABENARIVO Erica**.
Product photos remain hosted by their original sources (Pexels, Wikimedia Commons, etc.) and are
subject to their own licenses. The PostgreSQL JDBC driver is distributed under the BSD license.
