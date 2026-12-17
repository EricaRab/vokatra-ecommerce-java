# ============================================================================
#  Vokatra.mg — vérifications HTTP de bout en bout
#
#  Prérequis : l'application tourne sur Tomcat et la base de démonstration est
#  chargée. Le script utilise le compte johndoe@gmail.com / john1.
#
#  Exemple :
#    .\scripts\smoke-test.ps1
#    .\scripts\smoke-test.ps1 -BaseUrl "http://localhost:8080/vokatra"
# ============================================================================
[CmdletBinding()]
param(
    [string]$BaseUrl = "http://localhost:8080/vokatra",
    [string]$Psql = "psql"
)

$ErrorActionPreference = "Stop"
$BaseUrl = $BaseUrl.TrimEnd("/")

$script:passed = 0
$script:failed = 0

function Check {
    param([string]$Name, [bool]$Ok, [string]$Detail = "")
    if ($Ok) {
        $script:passed++
        Write-Host ("  [OK]   " + $Name) -ForegroundColor Green
    } else {
        $script:failed++
        if ($Detail) {
            Write-Host ("  [FAIL] " + $Name + " — " + $Detail) -ForegroundColor Red
        } else {
            Write-Host ("  [FAIL] " + $Name) -ForegroundColor Red
        }
    }
}

function Get-Page {
    param([string]$Path, $Session)
    $requestArgs = @{ Uri = $BaseUrl + $Path; UseBasicParsing = $true; TimeoutSec = 30 }
    if ($Session) { $requestArgs.WebSession = $Session }
    Invoke-WebRequest @requestArgs
}

function Post-Page {
    param([string]$Path, [hashtable]$Body, $Session)
    Invoke-WebRequest -Uri ($BaseUrl + $Path) -Method Post -Body $Body `
        -WebSession $Session -UseBasicParsing -TimeoutSec 30
}

function Get-Csrf {
    param([string]$Html)
    $match = [regex]::Match($Html, 'name="_csrf"\s+value="([^"]+)"')
    if ($match.Success) { return $match.Groups[1].Value }
    return ""
}

function Find-Psql {
    param([string]$Candidate)
    if (Get-Command $Candidate -ErrorAction SilentlyContinue) { return $Candidate }
    if (Test-Path $Candidate) { return $Candidate }
    $found = @(
        "C:\Program Files\PostgreSQL\18\bin\psql.exe",
        "C:\Program Files\PostgreSQL\17\bin\psql.exe",
        "C:\Program Files\PostgreSQL\16\bin\psql.exe",
        "C:\Program Files\PostgreSQL\15\bin\psql.exe"
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1
    return $found
}

function Query-Scalar {
    param([string]$Sql)
    if (-not $script:psqlPath) { return $null }
    $value = & $script:psqlPath -U postgres -h localhost -p 5432 -d vokatra -tAc $Sql
    if ($LASTEXITCODE -ne 0) { return $null }
    return ($value | Out-String).Trim()
}

$script:psqlPath = Find-Psql $Psql

Write-Host ""
Write-Host "Vokatra.mg — vérifications sur $BaseUrl" -ForegroundColor Cyan
Write-Host ""

# --- Pages publiques --------------------------------------------------------
Write-Host "Pages publiques"
$publicPages = @(
    "/", "/index.jsp", "/fruits.jsp", "/vegetables.jsp", "/leguminous.jsp",
    "/oilseeds.jsp", "/search.jsp", "/search_result.jsp?nameProduct=banana",
    "/product_info.jsp?id_product=1", "/Connect.jsp", "/inscription_step1.jsp",
    "/menu.jsp", "/categories.jsp"
)
foreach ($path in $publicPages) {
    try {
        $r = Get-Page $path
        Check $path ($r.StatusCode -eq 200 -and $r.Content -notmatch "HTTP Status 500")
    } catch {
        Check $path $false $_.Exception.Message
    }
}

# --- Catalogue --------------------------------------------------------------
Write-Host ""
Write-Host "Catalogue"
try {
    $r = Get-Page "/search_result.jsp?nameProduct=banana"
    Check "recherche « banana » (insensible à la casse)" ($r.Content -match "Banana")
} catch { Check "recherche « banana »" $false $_.Exception.Message }

try {
    $r = Get-Page "/search_result.jsp?nameProduct=a"
    Check "recherche terme court « a »" ($r.Content -match "Banana")
} catch { Check "recherche terme court « a »" $false $_.Exception.Message }

try {
    $r = Get-Page "/search_result.jsp?nameProduct=zzzz"
    Check "recherche sans résultat" ($r.Content -match "No product found")
} catch { Check "recherche sans résultat" $false $_.Exception.Message }

try {
    $r = Get-Page "/search_result.jsp?nameProduct=peanut"
    Check "recherche « peanut » (nouvelle catégorie)" ($r.Content -match "Peanut")
} catch { Check "recherche « peanut »" $false $_.Exception.Message }

try {
    $r = Get-Page "/product_info.jsp?id_product=1"
    Check "fiche nutritionnelle (Banana)" ($r.Content -match "Calories")
} catch { Check "fiche nutritionnelle (Banana)" $false $_.Exception.Message }

try {
    $r = Get-Page "/product_info.jsp?id_product=55"
    Check "fiche nutritionnelle (Peanut, oléagineux)" ($r.Content -match "Calories" -and $r.Content -match "Peanut")
} catch { Check "fiche nutritionnelle (Peanut)" $false $_.Exception.Message }

try {
    $r = Get-Page "/oilseeds.jsp"
    Check "catégorie oléagineux : 5 produits" (($r.Content -match "Peanut") -and ($r.Content -match "Cashew") -and ($r.Content -match "Sesame"))
} catch { Check "catégorie oléagineux" $false $_.Exception.Message }

# --- Accès protégés ---------------------------------------------------------
Write-Host ""
Write-Host "Sessions et accès protégés"
foreach ($protected in @("/viewKart.jsp", "/orders.jsp", "/check_out.jsp")) {
    try {
        $r = Get-Page $protected
        Check "$protected inaccessible sans session" ($r.BaseResponse.ResponseUri -match "index\.jsp\?etat=2")
    } catch { Check "$protected inaccessible sans session" $false $_.Exception.Message }
}

try {
    $r = Get-Page "/inscription_step2.jsp"
    Check "étape 2 inaccessible sans étape 1" ($r.BaseResponse.ResponseUri -match "inscription_step1\.jsp")
} catch { Check "étape 2 inaccessible sans étape 1" $false $_.Exception.Message }

# --- CSRF et connexion ------------------------------------------------------
Write-Host ""
Write-Host "Protection CSRF et connexion"
$session = New-Object Microsoft.PowerShell.Commands.WebRequestSession
try {
    $r = Post-Page "/Traitement.jsp" @{ mail = "johndoe@gmail.com"; password = "john1" } $session
    Check "connexion refusée sans jeton CSRF" ($r.BaseResponse.ResponseUri -match "Connect\.jsp\?etat=4")
} catch { Check "connexion refusée sans jeton CSRF" $false $_.Exception.Message }

$session = New-Object Microsoft.PowerShell.Commands.WebRequestSession
try {
    $loginPage = Get-Page "/Connect.jsp" $session
    $loginToken = Get-Csrf $loginPage.Content
    Check "jeton CSRF présent sur le formulaire de connexion" (-not [string]::IsNullOrWhiteSpace($loginToken))

    $r = Post-Page "/Traitement.jsp" @{ mail = "johndoe@gmail.com"; password = "mauvais"; _csrf = $loginToken } $session
    Check "connexion refusée avec un mauvais mot de passe" ($r.BaseResponse.ResponseUri -match "Connect\.jsp\?etat=0")

    $loginPage = Get-Page "/Connect.jsp" $session
    $loginToken = Get-Csrf $loginPage.Content
    $r = Post-Page "/Traitement.jsp" @{ mail = "johndoe@gmail.com"; password = "john1"; _csrf = $loginToken } $session
    Check "connexion du compte de démonstration" ($r.Content -match "Your account")
} catch { Check "connexion du compte de démonstration" $false $_.Exception.Message }

$cartPage = Get-Page "/viewKart.jsp" $session
$cartToken = Get-Csrf $cartPage.Content
Check "jeton CSRF renouvelé après connexion" (-not [string]::IsNullOrWhiteSpace($cartToken) -and $cartToken -ne $loginToken)

# --- Panier -----------------------------------------------------------------
Write-Host ""
Write-Host "Panier"
try {
    $r = Post-Page "/removeAll.jsp" @{ _csrf = $cartToken } $session
    Check "panier vidé avant les tests" ($r.Content -match "Current total 0 MGA")
} catch { Check "panier vidé avant les tests" $false $_.Exception.Message }

try {
    $r = Post-Page "/addKart.jsp" @{ id_product = 1; qtt = 2; price = 1; _csrf = "jeton-invalide" } $session
    Check "ajout refusé avec un jeton CSRF invalide" ($r.BaseResponse.ResponseUri -match "error=csrf")
    $r = Get-Page "/viewKart.jsp" $session
    Check "panier inchangé après un jeton invalide" ($r.Content -match "Current total 0 MGA")
} catch { Check "ajout refusé avec un jeton CSRF invalide" $false $_.Exception.Message }

try {
    $r = Post-Page "/addKart.jsp" @{ id_product = 1; qtt = 2; price = 1; _csrf = $cartToken } $session
    Check "ajout au panier (2 × Banana)" ($r.Content -match "Banana" -and $r.Content -match "5200 MGA")
    Check "prix relu en base, prix falsifié ignoré" ($r.Content -match "2600 MGA / kg" -and $r.Content -notmatch ">1 MGA")
} catch { Check "ajout au panier (2 × Banana)" $false $_.Exception.Message }

try {
    $r = Get-Page "/viewKart.jsp" $session
    $match = [regex]::Match($r.Content, 'name="id_kart"[^>]*value="(\d+)"')
    if ($match.Success) {
        $r = Post-Page "/remove.jsp" @{ id_kart = $match.Groups[1].Value; _csrf = $cartToken } $session
        Check "suppression d'une ligne du panier" ($r.Content -match "Current total 0 MGA")
    } else {
        Check "suppression d'une ligne du panier" $false "identifiant de ligne introuvable"
    }
} catch { Check "suppression d'une ligne du panier" $false $_.Exception.Message }

try {
    $null = Post-Page "/addKart.jsp" @{ id_product = 26; qtt = 1; _csrf = $cartToken } $session
    $r = Post-Page "/removeAll.jsp" @{ _csrf = $cartToken } $session
    Check "vidage complet du panier" ($r.Content -match "Current total 0 MGA")
} catch { Check "vidage complet du panier" $false $_.Exception.Message }

# --- Commande, stock et historique -----------------------------------------
Write-Host ""
Write-Host "Commande, stock et historique"

$stockBefore = Query-Scalar "SELECT stock FROM product WHERE id_product = 1"
if ($null -eq $stockBefore -or $stockBefore -eq "") {
    Write-Host "  [INFO] psql indisponible : les contrôles de stock seront ignorés." -ForegroundColor Yellow
} else {
    Check "stock initial de Banana lu en base" ([int]$stockBefore -ge 1) "stock=$stockBefore"

    # Deux lignes dont la somme dépasse le stock : la validation doit échouer
    $qty = [Math]::Min(20, [Math]::Max(1, [int]$stockBefore))
    $null = Post-Page "/addKart.jsp" @{ id_product = 1; qtt = $qty; _csrf = $cartToken } $session
    $null = Post-Page "/addKart.jsp" @{ id_product = 1; qtt = $qty; _csrf = $cartToken } $session

    try {
        $checkout = Get-Page "/check_out.jsp" $session
        $checkoutToken = Get-Csrf $checkout.Content
        $deliveryDate = (Get-Date).AddDays(3).ToString("yyyy-MM-dd")
        $r = Post-Page "/validate_order.jsp" @{
            address = "Lot II B 12, Antananarivo"; delivery_date = $deliveryDate;
            payment = "Orange Money"; _csrf = $checkoutToken
        } $session
        Check "commande refusée si le stock cumulé est insuffisant" ($r.Content -match "Not enough stock for Banana")
        $stockAfterFailure = Query-Scalar "SELECT stock FROM product WHERE id_product = 1"
        Check "stock inchangé après échec (transaction annulée)" ([int]$stockAfterFailure -eq [int]$stockBefore) "avant=$stockBefore après=$stockAfterFailure"
        $r = Get-Page "/viewKart.jsp" $session
        Check "panier conservé après échec de commande" ($r.Content -match "Banana")
    } catch { Check "commande refusée si le stock cumulé est insuffisant" $false $_.Exception.Message }

    $null = Post-Page "/removeAll.jsp" @{ _csrf = $cartToken } $session
}

try {
    $null = Post-Page "/addKart.jsp" @{ id_product = 1; qtt = 2; _csrf = $cartToken } $session
    $checkout = Get-Page "/check_out.jsp" $session
    $checkoutToken = Get-Csrf $checkout.Content
    $deliveryDate = (Get-Date).AddDays(5).ToString("yyyy-MM-dd")
    $r = Post-Page "/validate_order.jsp" @{
        address = "Lot II B 12, Antananarivo"; delivery_date = $deliveryDate;
        payment = "MVola"; _csrf = $checkoutToken
    } $session
    Check "commande confirmée avec livraison et paiement simulé" ($r.Content -match "Order confirmed" -and $r.Content -match "Lot II B 12" -and $r.Content -match "simulated")
    Check "page de confirmation : produit et total" ($r.Content -match "Banana" -and $r.Content -match "5200 MGA")

    $referenceMatch = [regex]::Match($r.BaseResponse.ResponseUri.AbsoluteUri, "ref=([^&]+)")
    $reference = if ($referenceMatch.Success) { [System.Uri]::UnescapeDataString($referenceMatch.Groups[1].Value) } else { "" }
    Check "référence de commande générée" ($reference -match "^VOK-\d{8}-[0-9A-F]{6}$") $reference

    $r = Get-Page "/orders.jsp" $session
    Check "historique des commandes accessible" ($r.Content -match "My orders" -and $r.Content -match [regex]::Escape($reference) -and $r.Content -match "Banana")
    Check "historique : paiement simulé affiché" ($r.Content -match "MVola \(simulated\)")

    if ($script:psqlPath) {
        $stockAfter = Query-Scalar "SELECT stock FROM product WHERE id_product = 1"
        if ($null -ne $stockBefore -and $stockBefore -ne "") {
            Check "stock décrémenté de 2 après commande" ([int]$stockAfter -eq ([int]$stockBefore - 2)) "avant=$stockBefore après=$stockAfter"
        }
        $orderRows = Query-Scalar "SELECT count(*) FROM kart WHERE state = 1 AND payment_reference = '$reference'"
        Check "commande enregistrée en base (state = 1)" ([int]$orderRows -eq 1) "lignes=$orderRows"
        $deliverySaved = Query-Scalar "SELECT delivery_address || '|' || payment_method || '|' || payment_status FROM kart WHERE state = 1 AND payment_reference = '$reference' LIMIT 1"
        Check "adresse, paiement et statut enregistrés" ($deliverySaved -match "Lot II B 12" -and $deliverySaved -match "MVola" -and $deliverySaved -match "simulated") $deliverySaved
    }

    $r = Get-Page "/viewKart.jsp" $session
    Check "panier vidé après commande" ($r.Content -match "Current total 0 MGA")
} catch { Check "commande confirmée avec livraison et paiement simulé" $false $_.Exception.Message }

# --- Déconnexion ------------------------------------------------------------
Write-Host ""
Write-Host "Déconnexion"
try {
    $r = Get-Page "/viewKart.jsp" $session
    $logoutToken = Get-Csrf $r.Content
    $r = Post-Page "/logOut.jsp" @{ _csrf = $logoutToken } $session
    Check "déconnexion" ($r.BaseResponse.ResponseUri -match "index\.jsp")
} catch { Check "déconnexion" $false $_.Exception.Message }

try {
    $r = Get-Page "/viewKart.jsp" $session
    Check "panier de nouveau protégé" ($r.BaseResponse.ResponseUri -match "etat=2")
} catch { Check "panier de nouveau protégé" $false $_.Exception.Message }

# --- Bilan ------------------------------------------------------------------
Write-Host ""
Write-Host ("Résultat : " + $script:passed + " réussite(s), " + $script:failed + " échec(s).") `
    -ForegroundColor $(if ($script:failed -eq 0) { "Green" } else { "Red" })

if ($script:failed -gt 0) { exit 1 }
