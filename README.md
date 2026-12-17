**🇫🇷 Français** | [🇬🇧 English](README.en.md)

# Vokatra.mg — Boutique en ligne de produits agricoles malgaches (Java/JSP & PostgreSQL)

> Projet de niveau **L2** (Java/JSP + PostgreSQL), **repris et amélioré** : site e-commerce de produits
> agricoles locaux destiné aux habitants d'Antananarivo. Catalogue de fruits, légumes, légumineuses et
> oléagineux, recherche, fiches nutritionnelles, compte client, panier, commande avec livraison,
> paiement mobile **simulé** (Orange Money / MVola) et historique des commandes.

<p align="center">
  <img src="docs/screenshots/00-apercu.png" alt="Page d'accueil de Vokatra.mg" width="900">
</p>

<p align="center">
  <img alt="Java" src="https://img.shields.io/badge/Java-17%2B%20(test%C3%A9%2021)-ED8B00?logo=openjdk&logoColor=white">
  <img alt="JSP / Servlets" src="https://img.shields.io/badge/JSP%20%2F%20Servlets-4.0-6DB33F">
  <img alt="Apache Tomcat" src="https://img.shields.io/badge/Apache%20Tomcat-9.0-F8DC75?logo=apachetomcat&logoColor=black">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-18-4169E1?logo=postgresql&logoColor=white">
  <img alt="Tests JUnit" src="https://img.shields.io/badge/tests-19%20JUnit%20%2B%2051%20HTTP-2ea44f">
  <img alt="Licence" src="https://img.shields.io/badge/licence-MIT-blue">
  <img alt="Interface" src="https://img.shields.io/badge/interface-en%20anglais-6b7280">
</p>

---

## Sommaire

- [Le projet](#le-projet)
- [Améliorations apportées](#améliorations-apportées)
- [Aperçu de l'application](#aperçu-de-lapplication)
- [Fonctionnalités](#fonctionnalités)
- [Règles de gestion et cas limites](#règles-de-gestion-et-cas-limites)
- [Stack technique](#stack-technique)
- [Architecture et diagrammes](#architecture-et-diagrammes)
- [Base de données](#base-de-données)
- [Installation](#installation)
- [Compte de démonstration](#compte-de-démonstration)
- [Tests et vérifications](#tests-et-vérifications)
- [Scripts disponibles](#scripts-disponibles)
- [Structure du projet](#structure-du-projet)
- [Sécurité](#sécurité)
- [Limites connues et perspectives](#limites-connues-et-perspectives)
- [Licence](#licence)

---

## Le projet

**Vokatra.mg** est un projet académique de **niveau L2** construit autour de Java/JSP et PostgreSQL.
Il a été **repris, corrigé, sécurisé, restructuré et testé** afin de proposer un parcours d'achat
fonctionnel de bout en bout :

- encourager la consommation de produits agricoles locaux et réduire les importations ;
- présenter des produits classés par catégories : **fruits**, **légumes**, **légumineuses** et
  **oléagineux** ;
- fournir des informations nutritionnelles pour une partie du catalogue ;
- permettre la création d'un compte, la gestion d'un panier, la validation d'une commande avec
  adresse et date de livraison, un paiement mobile **simulé**, une confirmation et un historique.

Le **design et l'identité visuelle d'origine sont conservés** : logo Vokatra.mg, palette orange
`#f07f3e`, vert `#5dad56`, prune `#2e1122`, fonds sombres et cartes claires. Le site est pensé pour
les écrans **desktop et tablette** (à partir de 768 px de large) ; la version téléphone n'est pas
encore prise en charge.

> **Langue de l'interface** : les libellés du site sont en anglais (choix d'origine conservé).
> La documentation est disponible en français et en anglais.

---

## Améliorations apportées

| Avant | Après |
| --- | --- |
| Mots de passe stockés en clair | Hachage **PBKDF2-HMAC-SHA256** salé (120 000 itérations) ; toute valeur en clair est refusée |
| Formulaires sans protection CSRF | Jeton **CSRF** en session, champ `_csrf` sur chaque formulaire mutant, vérification serveur et renouvellement à la connexion |
| Requêtes SQL concaténées | **`PreparedStatement`** paramétrés partout |
| Prix accepté depuis le navigateur | Prix **relu en base** via `INSERT … SELECT`, quantités bornées entre 1 et 20 |
| Stock affiché mais jamais décrémenté | Stock contrôlé à l'ajout et à la validation, **décrément transactionnel** avec verrouillage des lignes |
| Adresse et date de livraison non enregistrées | Adresse, date, moyen de paiement, référence et statut **enregistrés en base** |
| Pas d'historique des commandes | Pages **confirmation** et **historique** (`orders.jsp`), commandes rattachées au client |
| Catégorie « oléagineux » absente | Nouvelle catégorie **`oleagineux`** avec 5 produits et 5 fiches nutritionnelles |
| Pas de tests automatisés | **19 tests JUnit 5** + script de **51 vérifications HTTP** de bout en bout |
| Maquette fixe 1366 px | Mise à l'échelle proportionnelle de **768 à 1366 px** et **centrage** au-delà de 1366 px |
| Images distantes sans secours | Image locale de remplacement `pictures/placeholder-product.svg` si une photo ne charge pas |
| Anciennes erreurs 500 sur session absente | Redirections propres vers la connexion ou l'accueil |

---

## Aperçu de l'application

| Accueil (1366 px) | Catégorie fruits |
| :---: | :---: |
| ![Accueil](docs/screenshots/01-accueil.png) | ![Catégorie fruits](docs/screenshots/02-categorie-fruits.png) |
| **Recherche** | **Fiche nutritionnelle** |
| ![Recherche](docs/screenshots/03-recherche.png) | ![Fiche produit](docs/screenshots/04-fiche-produit.png) |
| **Connexion** | **Inscription — étape 1** |
| ![Connexion](docs/screenshots/05-connexion.png) | ![Inscription](docs/screenshots/06-inscription.png) |
| **Catégorie oléagineux** | **Panier** |
| ![Oléagineux](docs/screenshots/10-categorie-oleagineux.png) | ![Panier](docs/screenshots/07-panier.png) |
| **Livraison et paiement simulé** | **Commande confirmée** |
| ![Paiement](docs/screenshots/08-paiement.png) | ![Confirmation](docs/screenshots/11-commande-confirmee.png) |
| **Historique des commandes** | **Profil** |
| ![Historique](docs/screenshots/12-historique-commandes.png) | ![Profil](docs/screenshots/09-profil.png) |

Captures générées avec Chrome headless sur le site déployé, à 1366 px de large (largeur de référence
de la maquette).

---

## Fonctionnalités

### Visiteur
- **Accueil** : bannière, sections de présentation, accès aux catégories et pied de page.
- **Catégories** : listes de produits (`fruits.jsp`, `vegetables.jsp`, `leguminous.jsp`,
  `oilseeds.jsp`) avec photo, nom, prix en **MGA / kg**, quantité et ajout au panier.
- **Recherche** : formulaire sur les listes et page `search.jsp`, résultats insensibles à la casse
  (`ILIKE`), message dédié si aucun produit ne correspond.
- **Fiche nutritionnelle** (`product_info.jsp`) : description, calories, cholestérol et protéines
  lorsque la fiche existe ; message explicite sinon.
- **« Le saviez-vous ? »** : 3 anecdotes affichées sur la page de recherche.
- **Inscription en 2 étapes** : étape 1 (identifiant, e-mail, mot de passe confirmé), étape 2
  (prénom, nom, adresse, date de naissance, genre, téléphone).
- **Connexion / déconnexion** : compte de démonstration ou compte créé.

### Client connecté
- **Profil** (`Profil.jsp`) : informations personnelles et de livraison, lien vers les commandes,
  déconnexion en POST protégée par CSRF.
- **Panier** (`viewKart.jsp`) :
  - ajout d'un produit avec quantité (1 à 20) si le compte est connecté et le produit en stock ;
  - suppression d'une ligne (`remove.jsp`) et vidage complet (`removeAll.jsp`) en POST avec CSRF ;
  - total recalculé depuis la base (`SUM(total_price)`), prix formatés sans zéro inutile.
- **Commande** : écran livraison / paiement (`check_out.jsp`) avec adresse, date de livraison,
  choix **Orange Money** ou **MVola** ; validation (`validate_order.jsp`) transactionnelle.
- **Confirmation** (`order_confirmation.jsp`) : référence de commande, livraison, paiement simulé,
  lignes et total.
- **Historique** (`orders.jsp`) : commandes validées du client, regroupées par référence, avec
  adresse, date de livraison, moyen de paiement et détail des lignes.
- **Protection des pages** : panier, profil, commande, historique et étape 2 d'inscription
  redirigent proprement un visiteur non connecté.

### Catalogue livré

| Catégorie | Produits | Prix (MGA / kg) |
| --- | ---: | --- |
| Fruits (`fruit`) | 25 | 2 000 à 12 000 |
| Légumes (`vegetable`) | 24 | 1 900 à 3 600 |
| Légumineuses (`legumineuse`) | 5 | 2 800 à 3 500 |
| Oléagineux (`oleagineux`) | 5 | 3 500 à 12 000 |
| **Total** | **59** | 1 900 à 12 000 |

Le jeu de démonstration contient **20 fiches nutritionnelles** et **3 anecdotes**.

---

## Règles de gestion et cas limites

| Sujet | Traitement implémenté | Où |
| --- | --- | --- |
| **Accès protégé** | Vérification de `session.getAttribute("user_id")` en tête de JSP, redirection vers `Connect.jsp` ou `index.jsp?etat=2` | `viewKart.jsp`, `Profil.jsp`, `check_out.jsp`, `orders.jsp`, `order_confirmation.jsp`, `addKart.jsp`, `remove*.jsp`, `validate_order.jsp` |
| **Panier en cours vs commande validée** | Une seule table `kart` avec `state = 0` (panier) ou `state = 1` (commande) ; suppression et total ne portent que sur `state = 0` | `Kart.java`, `bdd/schema.sql` |
| **Prix falsifié** | Le prix n'est jamais lu depuis la requête : `INSERT … SELECT price FROM product WHERE id_product = ? AND stock >= ?` | `Kart.add_kart`, `addKart.jsp` |
| **Quantités** | Bornées entre 1 et 20 côté serveur ; `CHECK (quantity > 0)` en base | `addKart.jsp`, `bdd/schema.sql` |
| **Stock insuffisant à l'ajout** | Refus si le stock est inférieur à la quantité demandée, redirection avec `error=stock` | `Kart.add_kart`, `addKart.jsp` |
| **Stock insuffisant à la validation** | Contrôle du stock **cumulé par produit**, transaction annulée et panier conservé si insuffisant | `Kart.validate_order` |
| **Concurrence** | Verrouillage des lignes du panier et des produits (`FOR UPDATE`), décrément et mise à jour du panier dans la même transaction | `Kart.validate_order` |
| **Livraison** | Adresse obligatoire (255 caractères max), date valide et non passée | `Kart.validate_order`, `check_out.jsp` |
| **Paiement mobile** | Seuls `Orange Money` et `MVola` sont acceptés ; paiement **simulé** sans appel réel | `Kart.java`, `validate_order.jsp` |
| **Référence de commande** | Format `VOK-AAAAMMJJ-XXXXXX` (6 caractères hexadécimaux aléatoires) | `Kart.generateReference` |
| **Confirmation / historique** | Redirection vers `order_confirmation.jsp?ref=…` ; requêtes filtrées par `id_user` et par référence | `validate_order.jsp`, `Orders.java` |
| **Recherche** | `ILIKE '%terme%'` paramétré ; terme vide → 0 résultat ; échappement HTML à l'affichage | `Product.java`, `search_result.jsp`, `Html.escape` |
| **Fiche produit invalide** | Identifiant non numérique ou inconnu → redirection vers la recherche ; fiche absente → message dédié | `product_info.jsp`, `Product_info.java` |
| **Inscription en 2 étapes** | Données de l'étape 1 transportées par champs cachés échappés ; accès direct à l'étape 2 redirigé ; unicité `user_name` / `mail` en base | `inscription_step1.jsp`, `inscription_step2.jsp`, `bdd/schema.sql` |
| **Mots de passe** | Hachage PBKDF2 à l'inscription, vérification à la connexion ; aucun mot de passe en clair accepté | `PasswordUtil.java`, `Users.java` |
| **Tentatives de connexion** | 5 échecs consécutifs bloquent la session pendant 15 minutes | `LoginThrottle.java`, `Traitement.jsp` |
| **Faille CSRF** | Jeton en session, vérifié sur chaque POST mutant ; renouvelé après connexion | `Csrf.java`, formulaires JSP |
| **Images distantes** | URLs externes (Pexels, Wikimedia Commons, etc.) avec image locale de secours `placeholder-product.svg` | JSP, `webapp/pictures/` |

---

## Stack technique

| Couche | Technologie |
| --- | --- |
| Langage | **Java 17+** (compilé avec le JDK 21 Temurin, cible `--release 17`) |
| Web | **JSP 2.3 / Servlets 4.0** (`javax.servlet`), sans framework |
| Serveur d'application | **Apache Tomcat 9.0.125** (⚠️ Tomcat 10+ utilise `jakarta.*` et n'est pas compatible en l'état) |
| Base de données | **PostgreSQL 18.6** (compatible 14+) |
| Accès aux données | JDBC + pilote **PostgreSQL 42.7.14** (`webapp/WEB-INF/lib/`) |
| Front-end | JSP + CSS3 + JavaScript léger (`responsive.js`, validation et confirmation de mot de passe) |
| Build / déploiement | Scripts PowerShell (`build.ps1`, `run.ps1`, `db-init.ps1`) + `psql` |
| Tests | **JUnit 5** (JUnit Platform Console 1.10.2) + `smoke-test.ps1` (HTTP) |

> Aucun Maven/Gradle, aucun `npm install` : seuls le JDK, Tomcat 9, PostgreSQL et PowerShell sont
> nécessaires.

---

## Architecture et diagrammes

### Vue d'ensemble

```mermaid
flowchart LR
    subgraph Navigateur["Navigateur (desktop / tablette ≥ 768 px)"]
        UI["Pages JSP<br/>HTML + CSS + JS"]
    end

    subgraph Tomcat["Apache Tomcat 9 (/vokatra)"]
        JSP["JSP<br/>catalogue, recherche, panier, commande, profil…"]
        CLS["src/product<br/>Connect · Users · PasswordUtil · Csrf · LoginThrottle<br/>Product · Product_info · Kart · Orders · Facts · Html"]
    end

    DB[("PostgreSQL<br/>base vokatra")]

    UI <--> JSP
    JSP --> CLS
    CLS -->|"JDBC PreparedStatement"| DB
```

### Modèle de données

```mermaid
erDiagram
    USERS ||--o{ KART : "possède"
    CATEGORY ||--o{ PRODUCT : "classe"
    PRODUCT ||--o{ KART : "est ajouté"
    PRODUCT ||--o| PRODUCT_INFO : "fiche nutritionnelle"

    USERS {
        serial id_user PK
        varchar first_name
        varchar last_name
        varchar gender "f ou m"
        date birthdate
        varchar user_name UK
        varchar mail UK
        varchar password "PBKDF2"
        varchar phone
        varchar address
        int state "0 ou 1"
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
        int state "0 panier / 1 commande"
        varchar delivery_address
        date delivery_date
        varchar payment_method
        varchar payment_reference
        varchar payment_status "pending ou simulated"
    }
    FACTS {
        serial id_fact PK
        varchar facts
    }
```

### Cas d'utilisation

```mermaid
flowchart LR
    V(["Visiteur"])
    C(["Client connecté"])

    V --> UC1["Consulter l'accueil et les catégories"]
    V --> UC2["Rechercher un produit"]
    V --> UC3["Consulter une fiche nutritionnelle"]
    V --> UC4["Créer un compte (2 étapes)"]
    V --> UC5["Se connecter"]
    V --> UC6["Ajouter au panier (redirige vers la connexion)"]

    C --> UC7["Consulter son profil"]
    C --> UC8["Gérer son panier<br/>ajouter, retirer, vider"]
    C --> UC9["Renseigner livraison et paiement simulé"]
    C --> UC10["Valider la commande"]
    C --> UC11["Consulter la confirmation et l'historique"]
    C --> UC12["Se déconnecter"]
```

### Séquence — panier et commande

```mermaid
sequenceDiagram
    actor C as Client connecté
    participant L as Liste produits
    participant A as addKart.jsp
    participant K as Kart.java
    participant P as check_out.jsp / validate_order.jsp
    participant DB as PostgreSQL

    C->>L: quantité + bouton panier
    L->>A: POST id_product, qtt, _csrf
    A->>A: contrôle session + CSRF
    A->>K: add_kart(id_product, qtt, id_client)
    K->>DB: INSERT … SELECT prix FROM product WHERE stock >= ?
    A-->>C: redirection viewKart.jsp
    C->>P: GET check_out.jsp
    P->>C: formulaire adresse, date, Orange Money / MVola + _csrf
    C->>P: POST validate_order.jsp
    P->>P: contrôle session + CSRF
    P->>K: validate_order(id_client, adresse, date, paiement)
    K->>DB: BEGIN · SELECT … FOR UPDATE
    alt stock cumulé insuffisant
        K->>DB: ROLLBACK
        K-->>P: message d'erreur
        P-->>C: retour au checkout, panier conservé
    else stock suffisant
        K->>DB: UPDATE product SET stock = stock - quantité
        K->>DB: UPDATE kart SET state = 1, livraison, paiement, référence
        K->>DB: COMMIT
        P-->>C: redirection order_confirmation.jsp?ref=…
    end
    C->>P: GET orders.jsp
    P->>DB: commandes state = 1 du client
```

---

## Base de données

Scripts : [`bdd/schema.sql`](bdd/schema.sql) (tables, contraintes, index) puis
[`bdd/data.sql`](bdd/data.sql) (données de démonstration). Le schéma est réinitialisable : il commence
par `DROP TABLE IF EXISTS … CASCADE`.

### Tables

| Table | Rôle | Champs principaux |
| --- | --- | --- |
| `users` | Comptes clients | `id_user`, noms, genre (`f`/`m`), date de naissance, `user_name` et `mail` uniques, `password` (PBKDF2), téléphone, adresse, `state` |
| `category` | Catégories | `id_category`, `category_name` unique (`fruit`, `vegetable`, `legumineuse`, `oleagineux`) |
| `product` | Produits | `id_product`, `id_category` (FK), `product_name`, `price > 0`, `picture`, `stock >= 0` ; index catégorie et nom |
| `product_info` | Fiches nutritionnelles | `id_info`, `id_product` (FK unique, `ON DELETE CASCADE`), description, calories, cholestérol, protéines |
| `kart` | Panier et commandes | lignes du panier (`state = 0`) et commandes validées (`state = 1`), prix figés, livraison, paiement, référence ; index `(id_user, state)` et `payment_reference` |
| `facts` | Anecdotes | `id_fact`, `facts` |

### Choix de modélisation

- **Une seule table `kart`** pour le panier courant et les commandes validées : la validation passe
  les lignes de `state = 0` à `state = 1` et enregistre livraison/paiement dans la même transaction.
- **Prix figés** au moment de l'ajout et de la commande (`product_price`, `total_price`), toujours
  issus de `product.price`.
- **Intégrité** : clés étrangères, unicité (`user_name`, `mail`, `category_name`, `id_product` des
  fiches), contraintes `CHECK` sur quantités, prix, stock, genre, états et statut de paiement.
- **Paiement simulé** : `payment_method` vaut `Orange Money` ou `MVola`, `payment_reference` est la
  référence `VOK-…`, `payment_status` vaut `simulated` après validation.
- **Jeu de démonstration** : 4 catégories, 59 produits, 20 fiches nutritionnelles, 3 anecdotes et le
  compte `johndoe@gmail.com / john1` avec mot de passe déjà haché.
- **Images** : les URLs `picture` pointent vers des hébergements distants ; une connexion Internet est
  nécessaire pour les afficher, avec repli local sur `pictures/placeholder-product.svg`.

---

## Installation

### Prérequis

- **JDK 17 ou plus** (testé avec Eclipse Temurin **21.0.12.1**) avec `javac` et `jar`.
- **Apache Tomcat 9.x** (testé avec **9.0.125**) — Tomcat 10/11 n'est pas compatible (`javax.servlet`).
- **PostgreSQL 14+** (testé avec **18.6**) et le client `psql`.
- Le pilote JDBC PostgreSQL **42.7.14** est fourni dans `webapp/WEB-INF/lib/`.
- PowerShell (Windows) pour les scripts ; les commandes `psql`/`git` fonctionnent aussi sous
  Linux/macOS.
- Accès Internet pour les **images distantes** et, au premier lancement de `test.ps1`, pour
  télécharger le jar JUnit dans `tools/test-lib/` (ignoré par Git).

### 1. Cloner le projet

```powershell
git clone https://github.com/EricaRab/vokatra-ecommerce-java.git
cd vokatra-ecommerce-java
```

### 2. Créer la base et charger les données

```powershell
$env:PGPASSWORD = "root"      # mot de passe de l'utilisateur postgres
.\scripts\db-init.ps1
```

Ou manuellement :

```bash
createdb -U postgres vokatra
psql -U postgres -d vokatra -v ON_ERROR_STOP=1 -f bdd/schema.sql
psql -U postgres -d vokatra -v ON_ERROR_STOP=1 -f bdd/data.sql
```

> ⚠️ `bdd/schema.sql` commence par `DROP TABLE IF EXISTS … CASCADE` : `db-init.ps1` **réinitialise**
> une base `vokatra` existante. À réserver au développement.

Options de `db-init.ps1` : `-Database`, `-DbUser`, `-DbHost`, `-Port`, `-Psql`.

Résultat attendu : 59 produits, 20 fiches nutritionnelles, 3 anecdotes et 1 utilisateur de
démonstration.

### 3. Configurer la connexion à la base

`src/product/Connect.java` lit d'abord des variables d'environnement (ou des propriétés Java), avec
les valeurs par défaut suivantes :

| Variable | Valeur par défaut |
| --- | --- |
| `VOKATRA_DB_URL` | `jdbc:postgresql://localhost:5432/vokatra` |
| `VOKATRA_DB_USER` | `postgres` |
| `VOKATRA_DB_PASSWORD` | `root` |

Pour un autre serveur ou mot de passe, définissez ces variables dans l'environnement de Tomcat
(`setenv.bat` ou variables du service Windows) **avant** de démarrer Tomcat :

```powershell
$env:VOKATRA_DB_URL = "jdbc:postgresql://localhost:5432/vokatra"
$env:VOKATRA_DB_USER = "postgres"
$env:VOKATRA_DB_PASSWORD = "votre_mot_de_passe"
```

### 4. Compiler et construire le WAR

```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21"     # ou -JdkHome au script
.\scripts\build.ps1
```

Le script compile `src/product/*.java` en cible Java 17 dans `WEB-INF/classes`, embarque le pilote
JDBC et produit **`build/vokatra.war`**. Options : `-JdkHome`, `-JdbcJar`, `-ServletApiJar`.

### 5. Déployer et démarrer

```powershell
$env:CATALINA_HOME = "C:\apache-tomcat-9.0.125"
.\scripts\run.ps1
```

`run.ps1` compile si nécessaire, copie `build/vokatra.war` dans `%CATALINA_HOME%\webapps\vokatra.war`
puis démarre Tomcat. Options : `-SkipBuild`, `-TomcatHome`, `-JdkHome`. Si Tomcat tourne déjà, le WAR
est redéployé automatiquement.

Ouvrez ensuite : **<http://localhost:8080/vokatra/>**

---

## Compte de démonstration

Inséré par `bdd/data.sql` avec un mot de passe déjà haché en PBKDF2 :

| E-mail | Mot de passe | Profil |
| --- | --- | --- |
| `johndoe@gmail.com` | `john1` | John Doe (`doe`), compte de démonstration |

Les comptes créés via **Create Account** sont automatiquement enregistrés avec un mot de passe haché.

---

## Tests et vérifications

### Tests JUnit 5

```powershell
.\scripts\test.ps1
```

Le script compile le projet si nécessaire, télécharge le jar JUnit Platform Console dans
`tools/test-lib/` au premier lancement, compile `tests/` puis exécute les tests. Résultat attendu :

```text
[        19 tests found           ]
[        19 tests successful      ]
[         0 tests failed          ]
```

Couverture :

- `PasswordUtilTest` : format PBKDF2, sel unique, rejet des mots de passe en clair ou mal formés ;
- `HtmlTest` : échappement HTML/XSS et formatage des prix ;
- `CsrfTest` : génération, stabilité, validation, rotation du jeton ;
- `LoginThrottleTest` : blocage après 5 échecs, réinitialisation, expiration de la fenêtre ;
- `CatalogIntegrationTest` : 4 catégories, 5 oléagineux avec fiche, recherche `banana`, prix relu en
  base et rejet d'un mot de passe stocké en clair ; ces tests sont ignorés automatiquement si
  PostgreSQL n'est pas joignable.

Options : `-SkipBuild`, `-JdkHome`, `-JunitJar`, `-JunitVersion`.

### Vérifications HTTP de bout en bout

```powershell
.\scripts\smoke-test.ps1 -Psql "C:\Program Files\PostgreSQL\18\bin\psql.exe"
```

Prérequis : Tomcat tourne sur `/vokatra` et la base de démonstration est chargée. Le script se connecte
avec le compte de démonstration et vérifie **51 contrôles** :

- 13 pages publiques en HTTP 200 sans erreur 500 ;
- recherche insensible à la casse, terme court, absence de résultat, `peanut`, fiches nutritionnelles
  et catégorie oléagineux ;
- redirections des pages protégées et de l'étape 2 d'inscription ;
- refus de connexion sans jeton CSRF ou avec un mauvais mot de passe, connexion réussie et rotation
  du jeton ;
- panier : refus d'un jeton CSRF invalide, ajout avec prix relu en base, suppression, vidage ;
- commande refusée si le stock cumulé est insuffisant, transaction annulée et stock inchangé ;
- commande valide : confirmation, référence `VOK-…`, livraison et paiement enregistrés, historique ;
- décrément du stock de 2 en base, lignes de commande en `state = 1`, panier vidé ;
- déconnexion et protection renouvelée du panier.

Résultat obtenu :

```text
Résultat : 51 réussite(s), 0 échec(s).
```

> Le script crée une commande de test et décrémente le stock : relancez `.\scripts\db-init.ps1` pour
> revenir au jeu de démonstration initial.

Options : `-BaseUrl "http://localhost:8080/vokatra"`, `-Psql <chemin>`. Le script renvoie le code de
sortie `1` en cas d'échec (utilisable en CI). Sans `psql`, les contrôles de stock sont ignorés avec
un message d'information.

### Vérifications réalisées

- Chargement de `bdd/schema.sql` et `bdd/data.sql` sur PostgreSQL 18.6 (`ON_ERROR_STOP=1`).
- Compilation JDK 21 (`--release 17`), déploiement du WAR sur Tomcat 9.0.125, smoke test 51/51 et
  tests JUnit 19/19.
- Contrôle du rendu responsive dans Chrome headless aux largeurs **768, 1024, 1366 et 1920 px** :
  aucun débordement horizontal, mise à l'échelle proportionnelle puis centrage de la maquette.
- Captures d'écran régénérées sur le site déployé (dont oléagineux, confirmation et historique).

---

## Scripts disponibles

| Script | Rôle | Exemples |
| --- | --- | --- |
| `scripts/db-init.ps1` | Crée la base si besoin puis charge `schema.sql` et `data.sql` (réinitialise les tables) | `.\scripts\db-init.ps1 -DbUser postgres` |
| `scripts/build.ps1` | Compile les sources Java, embarque le pilote JDBC et produit `build/vokatra.war` | `.\scripts\build.ps1 -JdkHome "C:\Program Files\Java\jdk-21"` |
| `scripts/run.ps1` | Compile si nécessaire, copie le WAR dans Tomcat et démarre Tomcat 9 | `.\scripts\run.ps1 -TomcatHome "C:\apache-tomcat-9.0.125"` |
| `scripts/test.ps1` | Compile et exécute les 19 tests JUnit 5 | `.\scripts\test.ps1 -SkipBuild` |
| `scripts/smoke-test.ps1` | 51 vérifications HTTP de bout en bout (CSRF, panier, commande, stock, historique) | `.\scripts\smoke-test.ps1` |

Les scripts sont enregistrés en UTF-8 avec BOM pour fonctionner sous Windows PowerShell 5.1 comme sous
PowerShell 7.

---

## Structure du projet

```text
vokatra-ecommerce-java/
├── bdd/
│   ├── schema.sql                 # Tables, clés, index, contraintes (PostgreSQL 18)
│   └── data.sql                   # Compte démo, catégories, 59 produits, 20 fiches, 3 anecdotes
├── docs/
│   ├── design/                    # Logos, déclinaisons et visuels de marque
│   └── screenshots/               # Captures utilisées dans les README
├── scripts/
│   ├── build.ps1                  # Compilation + WAR
│   ├── run.ps1                    # Déploiement Tomcat 9
│   ├── db-init.ps1                # Création base + schéma + données
│   ├── test.ps1                   # Tests JUnit 5
│   └── smoke-test.ps1             # Vérifications HTTP (51 contrôles)
├── src/product/
│   ├── Connect.java               # Connexion JDBC (variables d'environnement)
│   ├── Users.java                 # Comptes : inscription, connexion, profil
│   ├── PasswordUtil.java          # PBKDF2-HMAC-SHA256 (hachage + vérification)
│   ├── Csrf.java                  # Jetons anti-CSRF en session
│   ├── LoginThrottle.java         # Limitation des tentatives de connexion
│   ├── Product.java               # Produits, catégories, recherche, stock
│   ├── Product_info.java          # Fiche nutritionnelle
│   ├── Kart.java                  # Panier et validation transactionnelle
│   ├── Orders.java                # Historique et détail des commandes
│   ├── OrderLine.java             # Ligne de commande enrichie
│   ├── OrderResult.java           # Résultat de validation de commande
│   ├── Facts.java                 # Anecdotes « Le saviez-vous ? »
│   ├── Category.java              # Modèle de catégorie
│   └── Html.java                  # Échappement HTML + formatage des prix
├── tests/product/
│   ├── PasswordUtilTest.java      # Hachage et vérification PBKDF2
│   ├── HtmlTest.java              # Échappement et formatage
│   ├── CsrfTest.java              # Jetons CSRF
│   ├── LoginThrottleTest.java     # Blocage après échecs
│   ├── CatalogIntegrationTest.java# Intégration catalogue (PostgreSQL)
│   └── FakeSession.java           # Session HTTP simulée pour les tests
├── webapp/
│   ├── index.jsp, fruits.jsp, vegetables.jsp, leguminous.jsp, oilseeds.jsp
│   ├── search.jsp, search_result.jsp, product_info.jsp
│   ├── Connect.jsp, Traitement.jsp, logOut.jsp, verification_connection.jsp
│   ├── inscription_step1.jsp, inscription_step2.jsp, Profil.jsp
│   ├── addKart.jsp, traitement_kart.jsp, viewKart.jsp, remove.jsp, removeAll.jsp
│   ├── check_out.jsp, validate_order.jsp, order_confirmation.jsp, orders.jsp
│   ├── menu.jsp, categories.jsp, popUpConnect.html
│   ├── *.css                      # Styles par écran + responsive.css
│   ├── responsive.js              # Mise à l'échelle 768–1366 px
│   ├── pictures/, skins/          # Logos, icônes, image de secours
│   └── WEB-INF/
│       ├── web.xml                # Descripteur (welcome file, session 30 min)
│       ├── lib/postgresql-42.7.14.jar
│       └── classes/               # Classes compilées (généré, ignoré par Git)
├── tools/                         # Tomcat local et jar JUnit (ignoré par Git)
├── build/                         # WAR et classes de test (ignoré par Git)
├── .gitignore
├── LICENSE
├── README.md                      # Documentation française
└── README.en.md                   # Documentation anglaise
```

---

## Sécurité

- **Mots de passe** : PBKDF2-HMAC-SHA256, sel aléatoire de 128 bits, 120 000 itérations, comparaison
  à temps constant (`MessageDigest.isEqual`). Les mots de passe en clair ou formats inconnus sont
  rejetés.
- **CSRF** : jeton aléatoire de 256 bits stocké en session et présent dans chaque formulaire mutant ;
  vérification serveur sur les POST et renouvellement à la connexion ; échec → redirection sans
  mutation.
- **Connexion** : limitation à 5 échecs consécutifs par session pendant 15 minutes, renouvellement de
  l'identifiant de session (`request.changeSessionId()`) après authentification.
- **Requêtes SQL** : tous les accès utilisent des `PreparedStatement` avec paramètres liés.
- **Panier et commande** : prix relu en base, quantités bornées, contrôle du stock, verrouillage
  `FOR UPDATE` et transaction atomique ; les commandes sont toujours filtrées par `id_user`.
- **XSS** : échappement HTML (`Html.escape`) des termes de recherche, noms, adresses, références et
  valeurs des champs cachés.
- **Sessions** : contrôle de présence des attributs avant cast et redirections au lieu d'erreurs 500 ;
  déconnexion avec `session.invalidate()`.
- **Validation des entrées** : champs obligatoires, genre limité à `f`/`m`, identifiants numériques
  contrôlés, adresse et date de livraison validées, moyens de paiement limités à une liste blanche.
- **Configuration** : identifiants PostgreSQL surchargeables par variables d'environnement ; aucun
  secret propre à un déploiement n'est versionné.

### Limites de sécurité restantes (assumées, projet académique)

- **Paiement simulé** : aucune transaction réelle, aucun appel aux API Orange Money / MVola.
- **HTTP en clair** : le déploiement local ne configure ni HTTPS ni cookies `Secure`.
- **Pas de rôles** : tout compte connecté accède aux mêmes pages ; pas d'interface d'administration.
- **Limitation par session** : le blocage des tentatives est stocké en session, pas dans une table
  partagée entre navigateurs.
- **Mot de passe** : seule une longueur minimale côté formulaire est demandée.

---

## Limites connues et perspectives

- **Téléphone (< 768 px)** : non pris en charge ; le site reste lisible avec un défilement horizontal.
- **Images distantes** : le catalogue dépend d'Internet ; le repli local évite les images cassées mais
  ne remplace pas les photos réelles.
- **Paiement mobile** : simulation uniquement ; une intégration réelle demanderait un compte marchand
  et une API.
- **Recherche** : recherche par sous-chaîne `ILIKE`, sans index plein texte ni filtres avancés.
- **Serveur** : Tomcat 9 obligatoire (`javax.servlet`) ; une migration vers Tomcat 10/11 demanderait
  de passer à `jakarta.servlet`.
- **Internationalisation** : interface en anglais uniquement ; les libellés pourraient être extraits
  dans des fichiers de ressources.

---

## Licence

Projet distribué sous licence [MIT](LICENSE). Copyright (c) 2026 **RABENARIVO Erica**.

Le logo, le design, la charte graphique et les visuels de marque **Vokatra.mg** appartiennent à
**RABENARIVO Erica**. Les photos produits restent hébergées par leurs sources d'origine (Pexels,
Wikimedia Commons, etc.) et soumises à leurs propres licences. Le pilote JDBC PostgreSQL est
distribué sous licence BSD.
