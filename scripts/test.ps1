# ============================================================================
#  Vokatra.mg — tests unitaires et d'intégration JUnit 5
#
#  Compile les classes de production (si nécessaire), compile les tests de
#  tests/ puis exécute JUnit Platform Console. Le jar JUnit est téléchargé
#  dans tools/test-lib au premier lancement (hors dépôt Git).
#
#  Exemples :
#    .\scripts\test.ps1
#    .\scripts\test.ps1 -SkipBuild
#    .\scripts\test.ps1 -JunitJar "C:\chemin\junit-platform-console-standalone.jar"
# ============================================================================
[CmdletBinding()]
param(
    [string]$JdkHome = $env:JAVA_HOME,
    [string]$JunitJar = $env:VOKATRA_JUNIT_JAR,
    [string]$JunitVersion = "1.10.2",
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$buildDir = Join-Path $root "build"
$testClassesDir = Join-Path $buildDir "test-classes"
$testSourcesDir = Join-Path $root "tests"

# --- 1. JDK ------------------------------------------------------------------
if (-not $JdkHome) {
    $candidate = @(
        "C:\Users\SCDUM\.jdks\temurin-21.0.12.1",
        "C:\Program Files\Java\jdk-21",
        "C:\Program Files\Java\jdk-17"
    ) | Where-Object { Test-Path (Join-Path $_ "bin\javac.exe") } | Select-Object -First 1
    if ($candidate) { $JdkHome = $candidate }
}
if (-not $JdkHome) {
    throw "JDK introuvable. Définissez JAVA_HOME ou passez -JdkHome <chemin>."
}
$javac = Join-Path $JdkHome "bin\javac.exe"
$java = Join-Path $JdkHome "bin\java.exe"
if (-not (Test-Path $javac) -or -not (Test-Path $java)) {
    throw "javac/java introuvables dans $JdkHome."
}

# --- 2. API Servlet (Tomcat 9) ----------------------------------------------
$servletApi = $env:VOKATRA_SERVLET_API_JAR
if (-not $servletApi -and $env:CATALINA_HOME) {
    $servletApi = Join-Path $env:CATALINA_HOME "lib\servlet-api.jar"
}
if (-not $servletApi -or -not (Test-Path $servletApi)) {
    $servletApi = Get-ChildItem (Join-Path $root "tools") -Recurse -Filter "servlet-api.jar" -ErrorAction SilentlyContinue |
        Select-Object -First 1 -ExpandProperty FullName
}
if (-not $servletApi) {
    throw "servlet-api.jar introuvable. Définissez CATALINA_HOME ou passez -ServletApiJar."
}

# --- 3. JUnit Platform Console ----------------------------------------------
if (-not $JunitJar) {
    $junitDir = Join-Path $root "tools\test-lib"
    New-Item -ItemType Directory -Force -Path $junitDir | Out-Null
    $JunitJar = Join-Path $junitDir "junit-platform-console-standalone-$JunitVersion.jar"
    if (-not (Test-Path $JunitJar)) {
        $url = "https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/$JunitVersion/junit-platform-console-standalone-$JunitVersion.jar"
        Write-Host "Téléchargement de JUnit $JunitVersion..." -ForegroundColor Cyan
        Invoke-WebRequest -Uri $url -OutFile $JunitJar -UseBasicParsing -TimeoutSec 120
    }
}
if (-not (Test-Path $JunitJar)) {
    throw "Jar JUnit introuvable : $JunitJar"
}

# --- 4. Compilation des classes de production -------------------------------
$classesDir = Join-Path $buildDir "war\WEB-INF\classes"
if (-not $SkipBuild -or -not (Test-Path (Join-Path $classesDir "product\PasswordUtil.class"))) {
    & (Join-Path $PSScriptRoot "build.ps1") -JdkHome $JdkHome
    if ($LASTEXITCODE -ne 0) { throw "La compilation du projet a échoué." }
}

# --- 5. Compilation des tests -----------------------------------------------
$jdbcJar = Join-Path $root "webapp\WEB-INF\lib\postgresql-42.7.14.jar"
if (-not (Test-Path $jdbcJar)) {
    $jdbcJar = Get-ChildItem (Join-Path $root "webapp\WEB-INF\lib") -Filter "postgresql-*.jar" |
        Select-Object -First 1 -ExpandProperty FullName
}

Remove-Item -Recurse -Force $testClassesDir -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $testClassesDir | Out-Null

$testFiles = Get-ChildItem $testSourcesDir -Recurse -Filter "*.java" | Select-Object -ExpandProperty FullName
if (-not $testFiles) { throw "Aucun test trouvé dans $testSourcesDir." }

$compileCp = @($classesDir, $servletApi, $junitJar, $jdbcJar) -join [IO.Path]::PathSeparator
& $javac --release 17 -encoding UTF-8 -cp $compileCp -d $testClassesDir @testFiles
if ($LASTEXITCODE -ne 0) { throw "La compilation des tests a échoué." }

# --- 6. Exécution JUnit -----------------------------------------------------
$runCp = @($classesDir, $testClassesDir, $servletApi, $jdbcJar) -join [IO.Path]::PathSeparator
Write-Host ""
Write-Host "Exécution des tests JUnit 5..." -ForegroundColor Cyan
& $java -jar $JunitJar execute --class-path $runCp --scan-class-path $testClassesDir --details=tree --disable-banner
$code = $LASTEXITCODE
Write-Host ""
if ($code -eq 0) {
    Write-Host "Tests JUnit : réussite." -ForegroundColor Green
} else {
    Write-Host "Tests JUnit : échec (code $code)." -ForegroundColor Red
}
exit $code
