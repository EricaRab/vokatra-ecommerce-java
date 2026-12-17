# ============================================================================
#  Vokatra.mg — création de la base et chargement des données de démonstration
#
#  ATTENTION : schema.sql supprime puis recrée les tables de la base cible.
#
#  Exemples :
#    .\scripts\db-init.ps1
#    .\scripts\db-init.ps1 -DbUser postgres -Port 5432
#    $env:PGPASSWORD="root"; .\scripts\db-init.ps1
# ============================================================================
[CmdletBinding()]
param(
    [string]$Database = "vokatra",
    [string]$DbUser   = "postgres",
    [string]$DbHost   = "localhost",
    [int]$Port        = 5432,
    [string]$Psql     = "psql"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot

# --- 1. Localiser psql ------------------------------------------------------
if (-not (Get-Command $Psql -ErrorAction SilentlyContinue) -and -not (Test-Path $Psql)) {
    $found = @(
        "C:\Program Files\PostgreSQL\18\bin\psql.exe",
        "C:\Program Files\PostgreSQL\17\bin\psql.exe",
        "C:\Program Files\PostgreSQL\16\bin\psql.exe",
        "C:\Program Files\PostgreSQL\15\bin\psql.exe"
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $found) {
        throw "psql introuvable. Installez PostgreSQL ou passez -Psql <chemin vers psql.exe>."
    }
    $Psql = $found
}

# --- 2. Mot de passe --------------------------------------------------------
if (-not $env:PGPASSWORD) {
    Write-Host "Mot de passe PostgreSQL pour l'utilisateur '$DbUser' :" -ForegroundColor Cyan
    $secure = Read-Host -AsSecureString
    $env:PGPASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))
}

# --- 3. Création de la base si nécessaire -----------------------------------
$exists = & $Psql -U $DbUser -h $DbHost -p $Port -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname = '$Database'"
if ($LASTEXITCODE -ne 0) { throw "Connexion PostgreSQL impossible (utilisateur $DbUser, hôte $DbHost)." }

if ($exists.Trim() -ne "1") {
    & $Psql -U $DbUser -h $DbHost -p $Port -d postgres -v ON_ERROR_STOP=1 -c "CREATE DATABASE `"$Database`";"
    if ($LASTEXITCODE -ne 0) { throw "Création de la base $Database impossible." }
    Write-Host "Base $Database créée." -ForegroundColor Green
} else {
    Write-Host "Base $Database déjà présente : le schéma va être réinitialisé."
}

# --- 4. Schéma puis données -------------------------------------------------
& $Psql -U $DbUser -h $DbHost -p $Port -d $Database -v ON_ERROR_STOP=1 -f (Join-Path $root "bdd\schema.sql")
if ($LASTEXITCODE -ne 0) { throw "Chargement de bdd\schema.sql impossible." }

& $Psql -U $DbUser -h $DbHost -p $Port -d $Database -v ON_ERROR_STOP=1 -f (Join-Path $root "bdd\data.sql")
if ($LASTEXITCODE -ne 0) { throw "Chargement de bdd\data.sql impossible." }

Write-Host ""
Write-Host "Base $Database prête : 59 produits, 20 fiches nutritionnelles, 3 anecdotes." -ForegroundColor Green
Write-Host "Compte de démonstration : johndoe@gmail.com / john1"
