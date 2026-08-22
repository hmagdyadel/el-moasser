# =============================================================================
# SonarQube Analysis Runner for Flutter (Windows PowerShell)
# =============================================================================
# Run this script at the end of each working day to analyze your code.
#
# Usage:
#   .\run_sonar_analysis.ps1
#   .\run_sonar_analysis.ps1 -SkipTests
#   .\run_sonar_analysis.ps1 -SkipBuildRunner
#   .\run_sonar_analysis.ps1 -SkipTests -SkipBuildRunner
# =============================================================================

param(
    [switch]$SkipTests,
    [switch]$SkipBuildRunner,
    [switch]$CI,
    [switch]$Help
)

# Configuration
$SONAR_OUTPUT_DIR = "build\sonar"
$ANALYSIS_FILE    = "build\sonar\dart_analysis.txt"
$SONAR_ISSUES     = "build\sonar\dart_issues.json"
$CONVERTER        = "dart_to_sonar_converter.py"
$SONAR_HOST       = if ($env:SONAR_HOST_URL) { $env:SONAR_HOST_URL } else { "http://localhost:9000" }

# Colors
function Write-Header  { Write-Host "`n$args" -ForegroundColor Cyan }
function Write-Step     { Write-Host "`n>> $args" -ForegroundColor Magenta }
function Write-OK       { Write-Host "   [OK] $args" -ForegroundColor Green }
function Write-Warn     { Write-Host "   [!!] $args" -ForegroundColor Yellow }
function Write-Err      { Write-Host "   [XX] $args" -ForegroundColor Red }
function Write-Info     { Write-Host "   [--] $args" -ForegroundColor Gray }

# Help
if ($Help) {
    Write-Host @"

  SonarQube Analysis Script for El Moasser App (Windows)

  Usage:
    .\run_sonar_analysis.ps1                  Full analysis
    .\run_sonar_analysis.ps1 -SkipTests       Skip tests & coverage
    .\run_sonar_analysis.ps1 -SkipBuildRunner  Skip code generation
    .\run_sonar_analysis.ps1 -Help             Show this help

  Environment Variables:
    SONAR_HOST_URL    SonarQube server URL (default: http://localhost:9000)
    SONAR_TOKEN       Authentication token

"@
    exit 0
}

# Timer
$startTime = Get-Date

# =============================================================================
Write-Header "============================================================"
Write-Header "  SonarQube Analysis - El Moasser App"
Write-Header "  $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Header "============================================================"

# =============================================================================
# Step 0: Check Prerequisites
# =============================================================================
Write-Step "Step 0: Checking Prerequisites"

$missing = $false

# Auto-detect Flutter path
$FLUTTER = "flutter"
$flutterPaths = @("flutter", "C:\flutter\bin\flutter.bat", "C:\src\flutter\bin\flutter.bat", "$env:USERPROFILE\flutter\bin\flutter.bat")
foreach ($fp in $flutterPaths) {
    try {
        $testVer = & $fp --version 2>&1 | Select-Object -First 1
        if ($testVer -match "Flutter") { $FLUTTER = $fp; break }
    } catch { continue }
}

$flutterVer = & $FLUTTER --version 2>&1 | Select-Object -First 1
if ($flutterVer -match "Flutter") { Write-OK "Flutter: $flutterVer" }
else { Write-Err "Flutter not found"; $missing = $true }

$pythonVer = python --version 2>&1
if ($LASTEXITCODE -eq 0) { Write-OK "Python: $pythonVer" }
else { Write-Err "Python not found"; $missing = $true }

if (!(Test-Path $CONVERTER)) { Write-Err "Converter not found: $CONVERTER"; $missing = $true }
else { Write-OK "Converter: $CONVERTER" }

if (!(Test-Path "sonar-project.properties")) { Write-Err "sonar-project.properties not found"; $missing = $true }
else { Write-OK "SonarQube config found" }

# Check sonar-scanner (optional)
$hasSonarScanner = $false
try {
    $scannerVer = sonar-scanner --version 2>&1 | Select-Object -First 1
    Write-OK "Sonar Scanner: $scannerVer"
    $hasSonarScanner = $true
} catch {
    Write-Warn "sonar-scanner not installed (Step 7 will be skipped)"
}

if ($missing) { Write-Err "Missing prerequisites. Aborting."; exit 1 }

# =============================================================================
# Step 1: Clean Previous Artifacts
# =============================================================================
Write-Step "Step 1: Cleaning Previous Artifacts"

if (Test-Path $SONAR_OUTPUT_DIR) { Remove-Item -Recurse -Force $SONAR_OUTPUT_DIR }
New-Item -ItemType Directory -Path $SONAR_OUTPUT_DIR -Force | Out-Null
Write-OK "Cleaned $SONAR_OUTPUT_DIR"

if (Test-Path "coverage") { Remove-Item -Recurse -Force "coverage" }
Write-OK "Cleaned coverage/"

# =============================================================================
# Step 2: Get Dependencies
# =============================================================================
Write-Step "Step 2: Getting Dependencies"

& $FLUTTER pub get 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) { Write-OK "Dependencies resolved" }
else { Write-Warn "flutter pub get had issues" }

# =============================================================================
# Step 3: Build Runner
# =============================================================================
if ($SkipBuildRunner) {
    Write-Step "Step 3: Build Runner (SKIPPED)"
    Write-Info "Skipped via -SkipBuildRunner flag"
} else {
    Write-Step "Step 3: Running Build Runner"

    $pubspec = Get-Content pubspec.yaml -Raw
    if ($pubspec -match "build_runner") {
        Write-Info "build_runner found, running code generation..."
        & $FLUTTER pub run build_runner build --delete-conflicting-outputs 2>&1 | Out-Null
        Write-OK "Code generation complete"
    } else {
        Write-Info "build_runner not in pubspec.yaml, skipping"
    }
}

# =============================================================================
# Step 4: Run Flutter Analyzer
# =============================================================================
Write-Step "Step 4: Running Code Analysis"

Write-Info "Running flutter analyze..."
& $FLUTTER analyze --no-pub --no-fatal-infos --no-fatal-warnings 2>&1 | Out-File -FilePath $ANALYSIS_FILE -Encoding UTF8

$issueCount = (Select-String -Path $ANALYSIS_FILE -Pattern "^\s*(error|warning|info|hint)" -AllMatches).Count
if ($issueCount -gt 0) {
    Write-Warn "Found $issueCount issue(s)"
} else {
    Write-OK "No issues found"
}
Write-OK "Output saved: $ANALYSIS_FILE"

# =============================================================================
# Step 5: Convert to SonarQube Format
# =============================================================================
Write-Step "Step 5: Converting to SonarQube Format"

python $CONVERTER $ANALYSIS_FILE $SONAR_ISSUES

if (Test-Path $SONAR_ISSUES) {
    $jsonData = Get-Content $SONAR_ISSUES -Raw | ConvertFrom-Json
    $sonarCount = $jsonData.issues.Count
    Write-OK "Generated $sonarCount SonarQube issues"
    Write-OK "Output: $SONAR_ISSUES"
} else {
    Write-Err "Failed to generate SonarQube issues"
    exit 1
}

# =============================================================================
# Step 6: Run Tests with Coverage
# =============================================================================
if ($SkipTests) {
    Write-Step "Step 6: Tests & Coverage (SKIPPED)"
    Write-Info "Skipped via -SkipTests flag"
} else {
    Write-Step "Step 6: Running Tests with Coverage"

    $testFiles = Get-ChildItem -Path "test" -Filter "*_test.dart" -Recurse -ErrorAction SilentlyContinue
    if ($testFiles.Count -gt 0) {
        Write-Info "Running $($testFiles.Count) test file(s)..."
        & $FLUTTER test --coverage --no-pub 2>&1 | Out-Null

        if (Test-Path "coverage\lcov.info") {
            $lines = (Get-Content "coverage\lcov.info").Count
            Write-OK "Coverage report: coverage\lcov.info ($lines lines)"
        } else {
            Write-Warn "No coverage file generated"
        }
    } else {
        Write-Warn "No test files found in test/"
    }
}

# =============================================================================
# Step 7: SonarQube Scanner
# =============================================================================
Write-Step "Step 7: SonarQube Scanner"

if (-not $hasSonarScanner) {
    Write-Warn "sonar-scanner not installed. Skipping."
    Write-Info "Analysis files ready for manual review:"
    Write-Info "  Issues: $SONAR_ISSUES"
    if (Test-Path "coverage\lcov.info") { Write-Info "  Coverage: coverage\lcov.info" }
} else {
    $scannerArgs = "-Dsonar.host.url=$SONAR_HOST"
    if ($env:SONAR_TOKEN) {
        $scannerArgs += " -Dsonar.login=$env:SONAR_TOKEN"
        Write-Info "Using SONAR_TOKEN for authentication"
    }
    if ($CI) {
        $scannerArgs += " -Dsonar.qualitygate.wait=true"
        Write-Info "CI mode: quality gate enabled"
    }

    Write-Info "Running sonar-scanner..."
    Invoke-Expression "sonar-scanner $scannerArgs"
    Write-OK "SonarQube analysis submitted"
}

# =============================================================================
# Summary
# =============================================================================
$elapsed = [math]::Round(((Get-Date) - $startTime).TotalSeconds)

Write-Host ""
Write-Header "============================================================"
Write-Header "  Analysis Complete!"
Write-Header "============================================================"
Write-Host ""
Write-Host "  Generated Files:" -ForegroundColor Cyan
Write-Host "    - Analysis:  $ANALYSIS_FILE" -ForegroundColor White
Write-Host "    - Issues:    $SONAR_ISSUES" -ForegroundColor White
if (Test-Path "coverage\lcov.info") {
    Write-Host "    - Coverage:  coverage\lcov.info" -ForegroundColor White
}
Write-Host ""

# Show quick issue summary
if (Test-Path $SONAR_ISSUES) {
    $data = Get-Content $SONAR_ISSUES -Raw | ConvertFrom-Json
    $issues = $data.issues

    if ($issues.Count -gt 0) {
        $critical = ($issues | Where-Object { $_.severity -eq "CRITICAL" }).Count
        $major    = ($issues | Where-Object { $_.severity -eq "MAJOR" }).Count
        $minor    = ($issues | Where-Object { $_.severity -eq "MINOR" }).Count
        $info     = ($issues | Where-Object { $_.severity -eq "INFO" }).Count

        Write-Host "  Issue Summary:" -ForegroundColor Cyan
        if ($critical -gt 0) { Write-Host "    CRITICAL: $critical" -ForegroundColor Red }
        if ($major -gt 0)    { Write-Host "    MAJOR:    $major" -ForegroundColor Yellow }
        if ($minor -gt 0)    { Write-Host "    MINOR:    $minor" -ForegroundColor Gray }
        if ($info -gt 0)     { Write-Host "    INFO:     $info" -ForegroundColor DarkGray }
        Write-Host "    TOTAL:    $($issues.Count)" -ForegroundColor White
        Write-Host ""

        # Show top 5 critical/major issues
        $topIssues = $issues | Where-Object { $_.severity -in @("CRITICAL", "MAJOR") } | Select-Object -First 5
        if ($topIssues.Count -gt 0) {
            Write-Host "  Top Issues to Fix:" -ForegroundColor Cyan
            foreach ($issue in $topIssues) {
                $sev = $issue.severity
                $color = if ($sev -eq "CRITICAL") { "Red" } else { "Yellow" }
                $file = Split-Path $issue.primaryLocation.filePath -Leaf
                $line = $issue.primaryLocation.textRange.startLine
                Write-Host "    [$sev] $($issue.ruleId) - $file`:$line" -ForegroundColor $color
            }
            Write-Host ""
        }
    } else {
        Write-Host "  No issues found - clean code!" -ForegroundColor Green
        Write-Host ""
    }
}

if (-not $CI) {
    Write-Host "  Dashboard: $SONAR_HOST/dashboard?id=el_moasser_app" -ForegroundColor Cyan
}
Write-Host "  Total time: ${elapsed}s" -ForegroundColor Gray
Write-Host ""
