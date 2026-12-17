# ============================================================================
#  Vokatra.mg — compilation et packaging
#
#  Produit build/vokatra.war, prêt à être copié dans les webapps de Tomcat 9.
#
#  Exemples :
#    .\scripts\build.ps1
#    .\scripts\build.ps1 -JdkHome "C:\Program Files\Java\jdk-21"
#    .\scripts\build.ps1 -JdbcJar "C:\libs\postgresql-42.7.14.jar"
# ============================================================================
[CmdletBinding()]
param(
    [string]$JdkHome = $env:JAVA_HOME,
    [string]$JdbcJar = $env:VOKATRA_JDBC_JAR,
    [string]$ServletApiJar = $env:VOKATRA_SERVLET_API_JAR
)

$ErrorActionPreference = "Stop"

$root     = Split-Path -Parent $PSScriptRoot
$webapp   = Join-Path $root "webapp"
$sources  = Join-Path $root "src\product"
$buildDir = Join-Path $root "build"
$warDir   = Join-Path $buildDir "war"
$warFile  = Join-Path $buildDir "vokatra.war"

# --- 1. Compilateur ---------------------------------------------------------
$javac = if ($JdkHome) { Join-Path $JdkHome "bin\javac.exe" } else { "javac" }
if (-not (Test-Path $javac) -and -not (Get-Command $javac -ErrorAction SilentlyContinue)) {
    throw "javac introuvable. Installez un JDK 17+ ou définissez JAVA_HOME / -JdkHome."
}

# --- 2. Pilote JDBC PostgreSQL ---------------------------------------------
if (-not $JdbcJar) {
    $candidate = Get-ChildItem (Join-Path $webapp "WEB-INF\lib") -Filter "postgresql-*.jar" -ErrorAction SilentlyContinue |
        Select-Object -First 1 -ExpandProperty FullName
    if ($candidate) { $JdbcJar = $candidate }
}
if (-not $JdbcJar) {
    $candidate = Get-ChildItem (Join-Path $env:USERPROFILE ".gradle\caches\modules-2\files-2.1\org.postgresql\postgresql") `
        -Recurse -Filter "postgresql-*.jar" -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notmatch "sources|javadoc" } |
        Select-Object -First 1 -ExpandProperty FullName
    if ($candidate) { $JdbcJar = $candidate }
}
if (-not $JdbcJar -or -not (Test-Path $JdbcJar)) {
    throw "Pilote JDBC PostgreSQL introuvable. Téléchargez postgresql-42.7.x.jar, placez-le dans webapp\WEB-INF\lib, ou passez -JdbcJar <chemin>."
}

# --- 2 bis. API Servlet (fournie par Tomcat, non embarquée dans le WAR) -------
if (-not $ServletApiJar -and $env:CATALINA_HOME) {
    $candidate = Join-Path $env:CATALINA_HOME "lib\servlet-api.jar"
    if (Test-Path $candidate) { $ServletApiJar = $candidate }
}
if (-not $ServletApiJar) {
    $candidate = Get-ChildItem (Join-Path $root "tools") -Recurse -Filter "servlet-api.jar" -ErrorAction SilentlyContinue |
        Select-Object -First 1 -ExpandProperty FullName
    if ($candidate) { $ServletApiJar = $candidate }
}
if (-not $ServletApiJar -or -not (Test-Path $ServletApiJar)) {
    throw "servlet-api.jar (Tomcat 9) introuvable. Définissez CATALINA_HOME ou passez -ServletApiJar <chemin>."
}

Write-Host "JDK    : $javac"
Write-Host "JDBC   : $JdbcJar"
Write-Host "Servlet: $ServletApiJar"

# --- 3. Copie de l'application web -----------------------------------------
if (Test-Path $buildDir) { Remove-Item $buildDir -Recurse -Force }
New-Item -ItemType Directory -Path $warDir, (Join-Path $warDir "WEB-INF\classes"), (Join-Path $warDir "WEB-INF\lib") -Force | Out-Null
Copy-Item (Join-Path $webapp "*") $warDir -Recurse -Force
Remove-Item (Join-Path $warDir "WEB-INF\classes") -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path (Join-Path $warDir "WEB-INF\classes") -Force | Out-Null

# --- 4. Compilation des classes Java ---------------------------------------
$javaFiles = Get-ChildItem $sources -Filter "*.java" | ForEach-Object { $_.FullName }
if (-not $javaFiles) { throw "Aucune source Java trouvée dans $sources." }

& $javac --release 17 -encoding UTF-8 -cp $ServletApiJar -d (Join-Path $warDir "WEB-INF\classes") $javaFiles
if ($LASTEXITCODE -ne 0) { throw "La compilation Java a échoué." }

# --- 5. Dépendance JDBC et archive WAR -------------------------------------
Copy-Item $JdbcJar (Join-Path $warDir "WEB-INF\lib") -Force

# L'outil `jar` du JDK produit une archive standard (l'extension .war est
# refusée par Compress-Archive sous Windows PowerShell 5.1).
$jarTool = $null
if ($JdkHome) {
    $candidate = Join-Path $JdkHome "bin\jar.exe"
    if (Test-Path $candidate) { $jarTool = $candidate }
}
if (-not $jarTool) {
    $cmd = Get-Command "jar" -ErrorAction SilentlyContinue
    if ($cmd) { $jarTool = $cmd.Source }
}
if ($jarTool) {
    & $jarTool cf $warFile -C $warDir .
    if ($LASTEXITCODE -ne 0) { throw "La création du WAR a échoué." }
} else {
    $zipFile = Join-Path $buildDir "vokatra.zip"
    Compress-Archive -Path (Join-Path $warDir "*") -DestinationPath $zipFile -Force
    Move-Item $zipFile $warFile -Force
}

Write-Host ""
Write-Host "WAR généré : $warFile" -ForegroundColor Green
Write-Host "Déployez-le dans <TOMCAT_HOME>\webapps\ puis ouvrez http://localhost:8080/vokatra/"
