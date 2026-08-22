# SonarQube Quick Reference – El Moasser App

> Essential commands, configurations, and troubleshooting at a glance.

---

## 📁 File Structure

```
el_moasser_app/
├── sonar-project.properties        ← SonarQube configuration
├── dart_to_sonar_converter.py      ← Dart → SonarQube converter
├── run_sonar_analysis.sh           ← Automation script
├── .github/workflows/sonarqube.yml ← GitHub Actions workflow
├── .gitlab-ci.yml                  ← GitLab CI pipeline
├── docs/
│   ├── SONARQUBE_SETUP_GUIDE.md    ← Full setup guide
│   └── QUICK_REFERENCE.md          ← This file
├── build/sonar/                    ← Generated (gitignored)
│   ├── dart_analysis.txt           ← Raw analyzer output
│   └── dart_issues.json            ← SonarQube issues JSON
└── coverage/
    └── lcov.info                   ← Test coverage report
```

---

## 🚀 Essential Commands

### First-Time Setup

```bash
# 1. Start SonarQube server (Docker)
docker run -d --name sonarqube -p 9000:9000 sonarqube:community

# 2. Open dashboard → create project → get token
open http://localhost:9000

# 3. Set environment variables
export SONAR_HOST_URL="http://localhost:9000"
export SONAR_TOKEN="your-token-here"

# 4. Make script executable
chmod +x run_sonar_analysis.sh

# 5. Install sonar-scanner
brew install sonar-scanner     # macOS
```

### Daily Usage

```bash
# Full analysis (recommended)
./run_sonar_analysis.sh

# Quick analysis (skip tests)
./run_sonar_analysis.sh --skip-tests

# Skip code generation
./run_sonar_analysis.sh --skip-build-runner

# CI mode (enforce quality gate)
./run_sonar_analysis.sh --ci

# Combine flags
./run_sonar_analysis.sh --skip-tests --skip-build-runner
```

### Manual Step-by-Step

```bash
# Dependencies
flutter pub get

# Code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Analyze
mkdir -p build/sonar
flutter analyze --no-pub --no-fatal-infos --no-fatal-warnings \
  > build/sonar/dart_analysis.txt 2>&1 || true

# Convert
python3 dart_to_sonar_converter.py \
  build/sonar/dart_analysis.txt build/sonar/dart_issues.json

# Test + coverage
flutter test --coverage --no-pub

# Scan
sonar-scanner -Dsonar.host.url=$SONAR_HOST_URL -Dsonar.login=$SONAR_TOKEN
```

---

## ⚙️ Configuration Reference

### sonar-project.properties

| Property | Value | Description |
|----------|-------|-------------|
| `sonar.projectKey` | `el_moasser_app` | Unique project identifier |
| `sonar.sources` | `lib` | Source directory |
| `sonar.tests` | `test` | Test directory |
| `sonar.sourceEncoding` | `UTF-8` | File encoding |
| `sonar.exclusions` | `**/*.g.dart,...` | Excluded file patterns |
| `sonar.externalIssuesReportPaths` | `build/sonar/dart_issues.json` | Issues file |
| `sonar.coverageReportPaths` | `coverage/lcov.info` | Coverage file |
| `sonar.qualitygate.wait` | `false` | Wait for gate (CI: true) |

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `SONAR_TOKEN` | *(none)* | Authentication token |
| `SONAR_HOST_URL` | `http://localhost:9000` | Server URL |
| `FLUTTER_BIN` | `flutter` | Flutter binary path |

### Excluded File Patterns

| Pattern | Generator |
|---------|-----------|
| `**/*.g.dart` | json_serializable, retrofit |
| `**/*.freezed.dart` | freezed |
| `**/*.gr.dart` | auto_route |
| `**/*.config.dart` | injectable |
| `**/*.gen.dart` | Various |
| `**/*.mocks.dart` | mockito |
| `**/generated/**` | Generated directory |
| `lib/firebase_options.dart` | FlutterFire CLI |

---

## 🔄 Severity Mapping

| Dart | → | SonarQube | Action |
|------|---|-----------|--------|
| `error` | → | `CRITICAL` | Fix immediately |
| `warning` | → | `MAJOR` | Fix soon |
| `info` | → | `MINOR` | Fix when convenient |
| `hint` | → | `INFO` | Consider fixing |

---

## 🐛 Quick Troubleshooting

| Problem | Solution |
|---------|----------|
| `sonar-scanner: command not found` | `brew install sonar-scanner` |
| `Not authorized` / 401 | Regenerate token, check `$SONAR_TOKEN` |
| No coverage in dashboard | Verify `coverage/lcov.info` exists with content |
| Generated files in results | Check `sonar.exclusions` patterns |
| Project not found | Match `sonar.projectKey` with SonarQube project |
| Docker OOM on Apple Silicon | Add `--platform linux/amd64`, increase Docker memory to 4GB |
| Scanner out of memory | `export SONAR_SCANNER_OPTS="-Xmx2048m"` |
| Analysis too slow | Use `--skip-tests`, verify exclusions |

---

## 🔗 CI/CD Secrets

### GitHub Actions

Set in **Settings → Secrets → Actions**:

| Secret | Required |
|--------|----------|
| `SONAR_TOKEN` | ✅ |
| `SONAR_HOST_URL` | ✅ |
| `CODECOV_TOKEN` | ❌ Optional |

### GitLab CI

Set in **Settings → CI/CD → Variables**:

| Variable | Protected | Masked |
|----------|-----------|--------|
| `SONAR_TOKEN` | ✅ | ✅ |
| `SONAR_HOST_URL` | ✅ | ❌ |

---

## 📊 Dashboard URL

```
http://localhost:9000/dashboard?id=el_moasser_app
```

---

## 🔧 Docker Commands

```bash
# Start SonarQube
docker start sonarqube

# Stop SonarQube
docker stop sonarqube

# View logs
docker logs -f sonarqube

# Restart
docker restart sonarqube

# Remove (preserves data volumes)
docker rm sonarqube

# Full reset (delete data)
docker rm -f sonarqube
docker volume prune
```

---

## 📋 Converter Script Usage

```bash
# Basic usage
python3 dart_to_sonar_converter.py <input> <output>

# Examples
python3 dart_to_sonar_converter.py analysis.txt issues.json
python3 dart_to_sonar_converter.py build/sonar/dart_analysis.txt build/sonar/dart_issues.json

# Auto-detects format:
#   • flutter analyze (human-readable with • separators)
#   • dart analyze --format=machine (pipe-separated)
```

---

## ✅ Quality Gate Thresholds (Recommended)

| Metric | Threshold |
|--------|-----------|
| Coverage on New Code | ≥ 80% |
| Duplicated Lines (New) | ≤ 3% |
| Maintainability Rating | A |
| Reliability Rating | A |
| Security Rating | A |
