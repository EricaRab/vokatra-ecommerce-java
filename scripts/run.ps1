# ============================================================================
#  Vokatra.mg — compilation puis déploiement sur un Tomcat 9 local
#
#  Exemples :
#    $env:CATALINA_HOME="C:\apache-tomcat-9.0.x"; .\scripts\run.ps1
#    .\scripts\run.ps1 -TomcatHome "C:\apache-tomcat-9.0.x"
#    .\scripts\run.ps1 -SkipBuild
# ============================================================================
[CmdletBinding()]
param(
    [string]$TomcatHome = $env:CATALINA_HOME,
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

$root    = Split-Path -Parent $PSScriptRoot
$warFile = Join-Path $root "build\vokatra.war"

if (-not $SkipBuild -or -not (Test-Path $warFile)) {
    & (Join-Path $PSScriptRoot "build.ps1")
}

if (-not $TomcatHome) {
    throw "Tomcat 9 introuvable. Définissez CATALINA_HOME ou passez -TomcatHome <dossier de Tomcat 9>."
}
if (-not (Test-Path (Join-Path $TomcatHome "bin\startup.bat"))) {
    throw "Ce dossier ne ressemble pas à une installation Tomcat 9 : $TomcatHome"
}

Copy-Item $warFile (Join-Path $TomcatHome "webapps\vokatra.war") -Force
Write-Host "WAR copié dans $TomcatHome\webapps" -ForegroundColor Green

$listening = $null
try {
    $listening = Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue
} catch { }

if ($listening) {
    Write-Host "Tomcat semble déjà démarré : le WAR va être redéployé automatiquement."
} else {
    Write-Host "Démarrage de Tomcat..."
    Start-Process -FilePath (Join-Path $TomcatHome "bin\startup.bat") -WorkingDirectory $TomcatHome -WindowStyle Hidden
}

Write-Host ""
Write-Host "Application : http://localhost:8080/vokatra/" -ForegroundColor Green
Write-Host "(le premier démarrage peut prendre quelques secondes)"
