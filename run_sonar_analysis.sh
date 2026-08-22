#!/usr/bin/env bash
# =============================================================================
# SonarQube Analysis Runner for Flutter Projects
# =============================================================================
# Orchestrates the complete code analysis workflow:
#   1. Clean previous artifacts
#   2. Get dependencies
#   3. Run build_runner (if applicable)
#   4. Run Dart/Flutter analyzer
#   5. Convert analysis output to SonarQube format
#   6. Run tests with coverage
#   7. Execute sonar-scanner
#
# Usage:
#   chmod +x run_sonar_analysis.sh
#   ./run_sonar_analysis.sh
#   ./run_sonar_analysis.sh --skip-tests
#   ./run_sonar_analysis.sh --skip-build-runner
#   ./run_sonar_analysis.sh --ci
#
# Environment Variables:
#   SONAR_TOKEN       - SonarQube authentication token
#   SONAR_HOST_URL    - SonarQube server URL (default: http://localhost:9000)
#   FLUTTER_BIN       - Path to flutter binary (default: flutter)
# =============================================================================

set -euo pipefail

# =============================================================================
# Configuration
# =============================================================================
SONAR_OUTPUT_DIR="build/sonar"
ANALYSIS_OUTPUT_FILE="build/sonar/dart_analysis.txt"
SONAR_ISSUES_FILE="build/sonar/dart_issues.json"
COVERAGE_DIR="coverage"
CONVERTER_SCRIPT="dart_to_sonar_converter.py"

FLUTTER_BIN="${FLUTTER_BIN:-flutter}"
SONAR_HOST_URL="${SONAR_HOST_URL:-http://localhost:9000}"

# Flags
SKIP_TESTS=false
SKIP_BUILD_RUNNER=false
CI_MODE=false

# =============================================================================
# Colors and Formatting
# =============================================================================
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

print_header() {
    echo ""
    echo -e "${BLUE}╔══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║${BOLD}${CYAN}  SonarQube Analysis for Flutter                        ${NC}${BLUE}║${NC}"
    echo -e "${BLUE}║${CYAN}  El Moasser App                                         ${NC}${BLUE}║${NC}"
    echo -e "${BLUE}╚══════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_step() {
    local step_num=$1
    local step_name=$2
    echo ""
    echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}${CYAN}  Step ${step_num}: ${step_name}${NC}"
    echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    echo -e "${GREEN}  ✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}  ⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}  ✗ $1${NC}"
}

print_info() {
    echo -e "${CYAN}  ℹ $1${NC}"
}

# =============================================================================
# Argument Parsing
# =============================================================================
parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --skip-tests)
                SKIP_TESTS=true
                shift
                ;;
            --skip-build-runner)
                SKIP_BUILD_RUNNER=true
                shift
                ;;
            --ci)
                CI_MODE=true
                shift
                ;;
            --help|-h)
                echo "Usage: $0 [OPTIONS]"
                echo ""
                echo "Options:"
                echo "  --skip-tests         Skip running tests and coverage"
                echo "  --skip-build-runner   Skip build_runner code generation"
                echo "  --ci                 Run in CI mode (enables quality gate wait)"
                echo "  -h, --help           Show this help message"
                echo ""
                echo "Environment Variables:"
                echo "  SONAR_TOKEN          SonarQube authentication token"
                echo "  SONAR_HOST_URL       SonarQube server URL (default: http://localhost:9000)"
                echo "  FLUTTER_BIN          Path to flutter binary (default: flutter)"
                exit 0
                ;;
            *)
                print_error "Unknown option: $1"
                echo "Use --help for usage information."
                exit 1
                ;;
        esac
    done
}

# =============================================================================
# Prerequisite Checks
# =============================================================================
check_prerequisites() {
    print_step "0" "Checking Prerequisites"

    local missing=false

    # Check Flutter
    if command -v "$FLUTTER_BIN" &>/dev/null; then
        local flutter_version
        flutter_version=$("$FLUTTER_BIN" --version 2>/dev/null | head -1)
        print_success "Flutter: $flutter_version"
    else
        print_error "Flutter not found. Install from https://flutter.dev"
        missing=true
    fi

    # Check Python 3
    if command -v python3 &>/dev/null; then
        local python_version
        python_version=$(python3 --version 2>&1)
        print_success "Python: $python_version"
    else
        print_error "Python 3 not found. Install Python 3.8+"
        missing=true
    fi

    # Check sonar-scanner
    if command -v sonar-scanner &>/dev/null; then
        local sonar_version
        sonar_version=$(sonar-scanner --version 2>&1 | head -1)
        print_success "Sonar Scanner: $sonar_version"
    else
        print_warning "sonar-scanner not found (needed for Step 7)"
        print_info "Install: brew install sonar-scanner (macOS)"
        print_info "         or download from https://docs.sonarqube.org/latest/analysis/scan/sonarscanner/"
    fi

    # Check converter script
    if [[ -f "$CONVERTER_SCRIPT" ]]; then
        print_success "Converter script found: $CONVERTER_SCRIPT"
    else
        print_error "Converter script not found: $CONVERTER_SCRIPT"
        missing=true
    fi

    # Check sonar-project.properties
    if [[ -f "sonar-project.properties" ]]; then
        print_success "SonarQube config found: sonar-project.properties"
    else
        print_error "SonarQube config not found: sonar-project.properties"
        missing=true
    fi

    if [[ "$missing" == true ]]; then
        print_error "Missing prerequisites. Please install required tools."
        exit 1
    fi
}

# =============================================================================
# Step 1: Clean Previous Artifacts
# =============================================================================
step_clean() {
    print_step "1" "Cleaning Previous Artifacts"

    # Clean sonar output directory
    rm -rf "$SONAR_OUTPUT_DIR"
    mkdir -p "$SONAR_OUTPUT_DIR"
    print_success "Cleaned $SONAR_OUTPUT_DIR"

    # Clean coverage
    rm -rf "$COVERAGE_DIR"
    print_success "Cleaned $COVERAGE_DIR"

    # Flutter clean (optional, can be slow)
    # Uncomment if you want a full clean each time:
    # $FLUTTER_BIN clean
    # print_success "Flutter clean completed"

    print_success "Artifact cleanup complete"
}

# =============================================================================
# Step 2: Get Dependencies
# =============================================================================
step_get_dependencies() {
    print_step "2" "Getting Dependencies"

    $FLUTTER_BIN pub get
    print_success "Dependencies resolved"
}

# =============================================================================
# Step 3: Run Build Runner (Conditional)
# =============================================================================
step_build_runner() {
    if [[ "$SKIP_BUILD_RUNNER" == true ]]; then
        print_step "3" "Build Runner (SKIPPED)"
        print_info "Skipped via --skip-build-runner flag"
        return
    fi

    print_step "3" "Running Build Runner"

    # Check if build_runner is in dependencies
    if grep -q "build_runner" pubspec.yaml 2>/dev/null; then
        print_info "build_runner found in pubspec.yaml, running code generation..."

        $FLUTTER_BIN pub run build_runner build --delete-conflicting-outputs 2>&1 || {
            print_warning "build_runner had warnings/errors (non-critical)"
        }
        print_success "Code generation complete"
    else
        print_info "build_runner not found in pubspec.yaml, skipping"
    fi
}

# =============================================================================
# Step 4: Run Dart/Flutter Analyzer
# =============================================================================
step_analyze() {
    print_step "4" "Running Code Analysis"

    print_info "Running flutter analyze..."

    # Run flutter analyze and capture output (don't fail on analysis issues)
    $FLUTTER_BIN analyze --no-pub --no-fatal-infos --no-fatal-warnings \
        > "$ANALYSIS_OUTPUT_FILE" 2>&1 || true

    local issue_count
    issue_count=$(grep -cE "^  (error|warning|info|hint)" "$ANALYSIS_OUTPUT_FILE" 2>/dev/null || echo "0")

    if [[ "$issue_count" -gt 0 ]]; then
        print_warning "Found $issue_count issue(s) in analysis"
    else
        print_success "No issues found in analysis"
    fi

    print_success "Analysis output saved to: $ANALYSIS_OUTPUT_FILE"
}

# =============================================================================
# Step 5: Convert to SonarQube Format
# =============================================================================
step_convert() {
    print_step "5" "Converting to SonarQube Format"

    python3 "$CONVERTER_SCRIPT" "$ANALYSIS_OUTPUT_FILE" "$SONAR_ISSUES_FILE"

    if [[ -f "$SONAR_ISSUES_FILE" ]]; then
        local sonar_issues
        sonar_issues=$(python3 -c "import json; data=json.load(open('$SONAR_ISSUES_FILE')); print(len(data.get('issues',[])))" 2>/dev/null || echo "0")
        print_success "Generated $sonar_issues SonarQube issues"
        print_success "Output: $SONAR_ISSUES_FILE"
    else
        print_error "Failed to generate SonarQube issues file"
        exit 1
    fi
}

# =============================================================================
# Step 6: Run Tests with Coverage
# =============================================================================
step_tests() {
    if [[ "$SKIP_TESTS" == true ]]; then
        print_step "6" "Running Tests (SKIPPED)"
        print_info "Skipped via --skip-tests flag"
        return
    fi

    print_step "6" "Running Tests with Coverage"

    # Check if test directory exists and has tests
    if [[ -d "test" ]] && find test -name "*_test.dart" -print -quit 2>/dev/null | grep -q .; then
        print_info "Running unit tests with coverage..."

        $FLUTTER_BIN test --coverage --no-pub 2>&1 || {
            print_warning "Some tests failed (results still captured)"
        }

        if [[ -f "coverage/lcov.info" ]]; then
            local coverage_lines
            coverage_lines=$(wc -l < coverage/lcov.info 2>/dev/null || echo "0")
            print_success "Coverage report generated: coverage/lcov.info ($coverage_lines lines)"
        else
            print_warning "No coverage file generated"
        fi
    else
        print_warning "No test files found in test/"
        print_info "Create tests to enable coverage reporting"
    fi
}

# =============================================================================
# Step 7: Execute SonarQube Scanner
# =============================================================================
step_sonar_scanner() {
    print_step "7" "Executing SonarQube Scanner"

    if ! command -v sonar-scanner &>/dev/null; then
        print_warning "sonar-scanner not installed. Skipping scanner execution."
        print_info "Analysis files are ready for manual upload:"
        print_info "  Issues: $SONAR_ISSUES_FILE"
        [[ -f "coverage/lcov.info" ]] && print_info "  Coverage: coverage/lcov.info"
        return
    fi

    # Build sonar-scanner command
    local sonar_cmd="sonar-scanner"

    # Add host URL
    sonar_cmd="$sonar_cmd -Dsonar.host.url=$SONAR_HOST_URL"

    # Add token if available
    if [[ -n "${SONAR_TOKEN:-}" ]]; then
        sonar_cmd="$sonar_cmd -Dsonar.login=$SONAR_TOKEN"
        print_info "Using SONAR_TOKEN for authentication"
    else
        print_warning "SONAR_TOKEN not set. Ensure sonar-scanner has credentials configured."
    fi

    # Enable quality gate wait in CI mode
    if [[ "$CI_MODE" == true ]]; then
        sonar_cmd="$sonar_cmd -Dsonar.qualitygate.wait=true"
        print_info "CI mode: Quality gate check enabled"
    fi

    print_info "Running: sonar-scanner..."

    eval "$sonar_cmd" 2>&1 || {
        print_error "SonarQube scanner failed"
        if [[ "$CI_MODE" == true ]]; then
            exit 1
        fi
    }

    print_success "SonarQube analysis submitted"
}

# =============================================================================
# Summary
# =============================================================================
print_summary() {
    echo ""
    echo -e "${BLUE}╔══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║${BOLD}${GREEN}  Analysis Complete!                                     ${NC}${BLUE}║${NC}"
    echo -e "${BLUE}╚══════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${CYAN}  Generated Files:${NC}"
    echo -e "    ${CYAN}•${NC} Analysis output:  $ANALYSIS_OUTPUT_FILE"
    echo -e "    ${CYAN}•${NC} SonarQube issues: $SONAR_ISSUES_FILE"
    [[ -f "coverage/lcov.info" ]] && echo -e "    ${CYAN}•${NC} Coverage report:  coverage/lcov.info"
    echo ""

    if [[ "$CI_MODE" == false ]]; then
        echo -e "${CYAN}  View results at: ${BOLD}${SONAR_HOST_URL}/dashboard?id=el_moasser_app${NC}"
    fi
    echo ""
}

# =============================================================================
# Main Execution
# =============================================================================
main() {
    parse_args "$@"
    print_header

    # Record start time
    local start_time
    start_time=$(date +%s)

    check_prerequisites
    step_clean
    step_get_dependencies
    step_build_runner
    step_analyze
    step_convert
    step_tests
    step_sonar_scanner
    print_summary

    # Calculate elapsed time
    local end_time elapsed
    end_time=$(date +%s)
    elapsed=$((end_time - start_time))
    echo -e "${CYAN}  Total time: ${elapsed}s${NC}"
    echo ""
}

main "$@"
