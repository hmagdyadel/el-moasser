# SonarQube Setup Guide for El Moasser App

> Complete guide for integrating SonarQube code quality analysis with a Flutter project using multiple flavors (dev, staging, prod).

---

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [SonarQube Server Setup](#sonarqube-server-setup)
3. [Project Configuration](#project-configuration)
4. [Local Analysis](#local-analysis)
5. [CI/CD Setup](#cicd-setup)
6. [Flavors & Generated Files](#flavors--generated-files)
7. [Understanding Results](#understanding-results)
8. [Troubleshooting](#troubleshooting)
9. [Best Practices](#best-practices)

---

## Prerequisites

### Required Tools

| Tool | Version | Installation |
|------|---------|-------------|
| Flutter SDK | 3.x+ | [flutter.dev](https://flutter.dev/docs/get-started/install) |
| Python | 3.8+ | `brew install python3` (macOS) |
| Java JDK | 17+ | `brew install openjdk@17` (macOS) |
| sonar-scanner | Latest | `brew install sonar-scanner` (macOS) |
| Docker | Latest | [docker.com](https://www.docker.com/get-started) (for server) |

### Verify Installation

```bash
# Check all tools
flutter --version
python3 --version
java -version
sonar-scanner --version
docker --version
```

---

## SonarQube Server Setup

### Option 1: Docker (Recommended for Local Development)

#### Quick Start

```bash
# Create a directory for SonarQube data persistence
mkdir -p ~/sonarqube/data ~/sonarqube/logs ~/sonarqube/extensions

# Run SonarQube Community Edition
docker run -d \
  --name sonarqube \
  -p 9000:9000 \
  -v ~/sonarqube/data:/opt/sonarqube/data \
  -v ~/sonarqube/logs:/opt/sonarqube/logs \
  -v ~/sonarqube/extensions:/opt/sonarqube/extensions \
  sonarqube:community
```

#### Docker Compose (Recommended)

Create `docker-compose.sonarqube.yml`:

```yaml
version: "3.8"

services:
  sonarqube:
    image: sonarqube:community
    container_name: sonarqube
    depends_on:
      - db
    ports:
      - "9000:9000"
    environment:
      SONAR_JDBC_URL: jdbc:postgresql://db:5432/sonar
      SONAR_JDBC_USERNAME: sonar
      SONAR_JDBC_PASSWORD: sonar
    volumes:
      - sonarqube_data:/opt/sonarqube/data
      - sonarqube_extensions:/opt/sonarqube/extensions
      - sonarqube_logs:/opt/sonarqube/logs
    restart: unless-stopped

  db:
    image: postgres:15
    container_name: sonarqube-db
    environment:
      POSTGRES_USER: sonar
      POSTGRES_PASSWORD: sonar
      POSTGRES_DB: sonar
    volumes:
      - postgresql:/var/lib/postgresql
      - postgresql_data:/var/lib/postgresql/data
    restart: unless-stopped

volumes:
  sonarqube_data:
  sonarqube_extensions:
  sonarqube_logs:
  postgresql:
  postgresql_data:
```

Run with:

```bash
docker compose -f docker-compose.sonarqube.yml up -d
```

#### macOS Apple Silicon Note

If running on M1/M2/M3 Mac, add platform specification:

```yaml
services:
  sonarqube:
    image: sonarqube:community
    platform: linux/amd64   # Required for Apple Silicon
    # ... rest of config
```

#### Initial Setup

1. Open **http://localhost:9000** in your browser
2. Login with default credentials: `admin` / `admin`
3. Change the default password when prompted
4. Create a new project:
   - **Project Key**: `el_moasser_app`
   - **Display Name**: `El Moasser App`
5. Generate an authentication token:
   - Go to **My Account → Security → Generate Tokens**
   - Name: `el-moasser-scanner`
   - Type: **Project Analysis Token**
   - Copy the token (you won't see it again!)

### Option 2: SonarCloud (Hosted)

1. Sign up at [sonarcloud.io](https://sonarcloud.io)
2. Create a new project linked to your repository
3. Note your **organization key** and **project key**
4. Update `sonar-project.properties`:
   ```properties
   sonar.organization=your-org-key
   sonar.host.url=https://sonarcloud.io
   ```

---

## Project Configuration

### File Structure

```
el_moasser_app/
├── sonar-project.properties      # SonarQube configuration
├── dart_to_sonar_converter.py    # Dart → SonarQube converter
├── run_sonar_analysis.sh         # Automation script
├── .github/workflows/
│   └── sonarqube.yml             # GitHub Actions workflow
├── .gitlab-ci.yml                # GitLab CI pipeline
├── lib/                          # Source code (analyzed)
├── test/                         # Unit tests
├── coverage/                     # Generated coverage reports
└── build/sonar/                  # Generated analysis files
    ├── dart_analysis.txt         # Raw analyzer output
    └── dart_issues.json          # SonarQube-format issues
```

### sonar-project.properties

The configuration file is pre-configured with:

- **Project key**: `el_moasser_app` (update if different in SonarQube)
- **Source directory**: `lib/`
- **Test directory**: `test/`
- **Exclusions**: All generated file patterns (`.g.dart`, `.freezed.dart`, etc.)
- **Coverage**: `coverage/lcov.info`
- **External issues**: `build/sonar/dart_issues.json`

#### Key Settings to Update

```properties
# Update these to match your SonarQube project:
sonar.projectKey=el_moasser_app
sonar.projectName=El Moasser App

# Uncomment and set for SonarCloud:
# sonar.organization=your-org-key
```

### Environment Variables

Set these in your shell profile (`~/.zshrc` or `~/.bashrc`):

```bash
# SonarQube Configuration
export SONAR_HOST_URL="http://localhost:9000"
export SONAR_TOKEN="your-token-here"
```

---

## Local Analysis

### Quick Start (One Command)

```bash
# Make the script executable (first time only)
chmod +x run_sonar_analysis.sh

# Run complete analysis
./run_sonar_analysis.sh
```

### Step-by-Step Manual Analysis

```bash
# 1. Get dependencies
flutter pub get

# 2. Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# 3. Run analyzer and save output
mkdir -p build/sonar
flutter analyze --no-pub --no-fatal-infos --no-fatal-warnings \
  > build/sonar/dart_analysis.txt 2>&1 || true

# 4. Convert to SonarQube format
python3 dart_to_sonar_converter.py \
  build/sonar/dart_analysis.txt \
  build/sonar/dart_issues.json

# 5. Run tests with coverage
flutter test --coverage --no-pub

# 6. Run SonarQube scanner
sonar-scanner \
  -Dsonar.host.url=$SONAR_HOST_URL \
  -Dsonar.login=$SONAR_TOKEN
```

### Script Options

```bash
# Skip tests (analysis only)
./run_sonar_analysis.sh --skip-tests

# Skip build_runner
./run_sonar_analysis.sh --skip-build-runner

# CI mode (enforces quality gate)
./run_sonar_analysis.sh --ci

# Combine flags
./run_sonar_analysis.sh --skip-tests --skip-build-runner

# Show help
./run_sonar_analysis.sh --help
```

### View Results

After analysis, open your SonarQube dashboard:

```
http://localhost:9000/dashboard?id=el_moasser_app
```

---

## CI/CD Setup

### GitHub Actions

#### 1. Add Repository Secrets

Go to **Settings → Secrets and variables → Actions** and add:

| Secret | Value |
|--------|-------|
| `SONAR_TOKEN` | Your SonarQube project token |
| `SONAR_HOST_URL` | SonarQube server URL (e.g., `https://sonar.yourcompany.com`) |
| `CODECOV_TOKEN` | *(Optional)* Codecov.io token |

#### 2. Workflow File

The workflow is located at `.github/workflows/sonarqube.yml` and includes:

- **Trigger**: Push to `main`/`develop` + Pull Requests
- **Caching**: Flutter SDK + pub dependencies
- **Jobs**:
  1. `analyze` – Flutter analysis + tests + coverage
  2. `sonarqube` – Scanner execution + quality gate check
  3. `quality-gate-status` – Final status report

#### 3. Branch Protection (Recommended)

In **Settings → Branches → Branch protection rules**, add:

- Require status checks: `SonarQube Scan`, `Quality Gate Status`
- Require branches to be up to date

### GitLab CI

#### 1. Add CI/CD Variables

Go to **Settings → CI/CD → Variables** and add:

| Variable | Value | Protected | Masked |
|----------|-------|-----------|--------|
| `SONAR_TOKEN` | Your SonarQube token | ✅ | ✅ |
| `SONAR_HOST_URL` | SonarQube server URL | ✅ | ❌ |

#### 2. Pipeline File

The pipeline is defined in `.gitlab-ci.yml` with stages:

1. **prepare** – Dependencies + code generation
2. **analyze** – Static analysis + conversion
3. **test** – Test execution + coverage
4. **sonarqube** – Scanner + quality gate

#### 3. Quality Gate Behavior

| Branch | Quality Gate Failure |
|--------|---------------------|
| `main` | ❌ Pipeline fails |
| `develop` | ❌ Pipeline fails |
| `feature/*` | ⚠️ Allowed to fail |
| `hotfix/*` | ⚠️ Allowed to fail |
| Merge Requests | ❌ Pipeline fails |

---

## Flavors & Generated Files

### How Flavors Are Handled

This SonarQube setup is **flavor-agnostic** by design:

- **Analysis** runs on `lib/` source code directly (no compilation needed)
- **Tests** run without flavor selection (default Flutter test runner)
- **Generated files** from all flavors are excluded via glob patterns
- **CI/CD** does not require flavor-specific build steps for analysis

### Flavor Structure in This Project

```
lib/flavors/
├── flavor_config.dart    # FlavorConfig class (analyzed)
├── main_dev.dart         # Dev entry point
├── main_prod.dart        # Prod entry point
└── main_staging.dart     # Staging entry point
```

The `flavor_config.dart` file is analyzed as regular source code. The entry point files (`main_*.dart`) are simple wrappers that configure the flavor and are included in analysis.

### Generated File Exclusions

The following patterns are excluded from SonarQube analysis:

| Pattern | Source |
|---------|--------|
| `**/*.g.dart` | json_serializable, retrofit |
| `**/*.freezed.dart` | freezed |
| `**/*.gr.dart` | auto_route |
| `**/*.config.dart` | injectable |
| `**/*.gen.dart` | Various generators |
| `**/*.mocks.dart` | mockito |
| `**/generated/**` | Generated directory |
| `lib/firebase_options.dart` | FlutterFire CLI |

---

## Understanding Results

### SonarQube Dashboard

After analysis, you'll find:

1. **Quality Gate** – Pass/Fail status based on thresholds
2. **Bugs** – Reliability issues (from Dart errors)
3. **Vulnerabilities** – Security-related code patterns
4. **Code Smells** – Maintainability issues (lint warnings, unused code)
5. **Coverage** – Test coverage percentage
6. **Duplications** – Duplicated code blocks

### Severity Mapping

| Dart Severity | SonarQube Severity | Priority |
|---------------|-------------------|----------|
| error | CRITICAL | Fix immediately |
| warning | MAJOR | Fix soon |
| info | MINOR | Fix when convenient |
| hint | INFO | Consider fixing |

### Issue Type Classification

| Category | Examples |
|----------|----------|
| **BUG** | `null_check_on_nullable_type_parameter`, `missing_return`, `dead_code` |
| **VULNERABILITY** | `avoid_print`, `unsafe_html`, `avoid_dynamic_calls` |
| **CODE_SMELL** | `unused_import`, `prefer_const_constructors`, style issues |

---

## Troubleshooting

### Common Issues

#### 1. "sonar-scanner: command not found"

```bash
# macOS
brew install sonar-scanner

# Or download manually and add to PATH:
export PATH="$PATH:/path/to/sonar-scanner/bin"
```

#### 2. "Project not found" Error

Ensure the project key matches:
```bash
# Check your sonar-project.properties
grep sonar.projectKey sonar-project.properties

# Should match the project key in SonarQube dashboard
```

#### 3. No Coverage Data Appearing

```bash
# Verify coverage file exists and has content
cat coverage/lcov.info | head -20

# Ensure file paths in lcov.info match sonar.sources
# Paths should be relative: lib/features/login/...

# Re-run tests with coverage
flutter test --coverage --no-pub
```

#### 4. "Not authorized" / 401 Error

```bash
# Verify token is set
echo $SONAR_TOKEN

# Re-generate token in SonarQube:
# My Account → Security → Generate Tokens

# Pass token directly
sonar-scanner -Dsonar.login=YOUR_TOKEN
```

#### 5. Generated Files Appearing in Analysis

```bash
# Verify exclusions in sonar-project.properties
grep "sonar.exclusions" sonar-project.properties

# Check if generated files have the correct suffix
find lib -name "*.g.dart" -o -name "*.freezed.dart" | head -5
```

#### 6. Docker: SonarQube Fails to Start on Apple Silicon

```bash
# Use Rosetta emulation
docker run -d --platform linux/amd64 \
  --name sonarqube \
  -p 9000:9000 \
  sonarqube:community

# Or increase Docker memory (SonarQube needs 2GB+)
# Docker Desktop → Settings → Resources → Memory → 4GB
```

#### 7. "OutOfMemoryError" in SonarQube Scanner

```bash
# Increase scanner memory
export SONAR_SCANNER_OPTS="-Xmx2048m"
sonar-scanner
```

#### 8. Analysis Takes Too Long

```bash
# Skip tests for quick analysis
./run_sonar_analysis.sh --skip-tests

# Ensure generated files are excluded (they add scanning time)
# Check sonar.exclusions in sonar-project.properties
```

#### 9. GitLab CI Pipeline Fails at SonarQube Stage

Check:
1. `SONAR_TOKEN` and `SONAR_HOST_URL` are set in CI/CD Variables
2. SonarQube server is accessible from GitLab Runner
3. Project exists in SonarQube with matching project key

#### 10. "No files nor directories matching" Warning

This usually means the source path doesn't exist:
```bash
# Verify lib/ directory exists at project root
ls -la lib/

# Ensure you're running from the project root
pwd
```

---

## Best Practices

### For Flutter Projects

1. **Run analysis before committing**: Use `./run_sonar_analysis.sh --skip-tests` for quick feedback
2. **Keep generated files excluded**: Always update exclusion patterns when adding new code generators
3. **Write tests**: Coverage data helps SonarQube identify untested code paths
4. **Fix CRITICAL/MAJOR issues first**: Focus on bugs before code smells
5. **Use pre-commit hooks**: Add analysis to your Git hooks for early detection

### For CI/CD

1. **Cache aggressively**: Cache `.pub-cache` and `.sonar` directories
2. **Separate analysis from quality gate**: Run scan and gate check in different jobs
3. **Enforce quality gate on main branches**: Allow failures on feature branches during development
4. **Upload artifacts**: Always save analysis files for debugging

### For Team Collaboration

1. **Set quality profiles**: Customize which rules to enforce in SonarQube admin
2. **Configure quality gates**: Set thresholds for coverage, duplications, etc.
3. **Review new code**: Focus on issues in changed code, not the entire codebase
4. **Document exceptions**: When suppressing rules, add comments explaining why

### Recommended Quality Gate Settings

| Metric | Operator | Value |
|--------|----------|-------|
| Coverage on New Code | ≥ | 80% |
| Duplicated Lines on New Code | ≤ | 3% |
| Maintainability Rating | ≤ | A |
| Reliability Rating | ≤ | A |
| Security Rating | ≤ | A |

---

## Additional Resources

- [SonarQube Documentation](https://docs.sonarqube.org/latest/)
- [SonarQube Generic Issue Import](https://docs.sonarqube.org/latest/analysis/generic-issue/)
- [Flutter Analyzer Documentation](https://dart.dev/tools/analysis)
- [Dart Linter Rules](https://dart.dev/tools/linter-rules)
- [LCOV Coverage Format](https://ltp.sourceforge.net/coverage/lcov/geninfo.1.php)
