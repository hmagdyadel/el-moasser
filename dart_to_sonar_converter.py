#!/usr/bin/env python3
"""
Dart/Flutter Analyzer to SonarQube Generic Issue Import Converter

Converts output from `flutter analyze` or `dart analyze --format=machine`
into SonarQube Generic Issue Import JSON format.

Usage:
    python3 dart_to_sonar_converter.py <input_file> <output_file>
    python3 dart_to_sonar_converter.py dart_analysis.txt sonar_issues.json

Supported input formats:
    1. flutter analyze (human-readable):
       info • Unused import • lib/main.dart:3:8 • unused_import

    2. dart analyze --format=machine:
       INFO|LINT|UNUSED_IMPORT|lib/main.dart|3|8|12|Unused import.

Author: Auto-generated for el_moasser_app
Python: 3.8+
"""

import json
import re
import sys
import os
from typing import List, Dict, Optional, Tuple


# ============================================================================
# Severity Mapping: Dart → SonarQube
# ============================================================================
SEVERITY_MAP = {
    # Dart severity → SonarQube severity
    "error": "CRITICAL",
    "warning": "MAJOR",
    "info": "MINOR",
    "hint": "INFO",
    # Machine format uppercase
    "ERROR": "CRITICAL",
    "WARNING": "MAJOR",
    "INFO": "MINOR",
    "HINT": "INFO",
}

# ============================================================================
# Issue Type Classification
# ============================================================================
# Rules that indicate potential bugs
BUG_RULES = frozenset({
    "null_check_on_nullable_type_parameter",
    "null_aware_in_condition",
    "null_aware_in_logical_operator",
    "invalid_use_of_protected_member",
    "invalid_override",
    "missing_return",
    "dead_code",
    "dead_code_on_catch_subtype",
    "division_optimization",
    "invalid_assignment",
    "argument_type_not_assignable",
    "return_of_invalid_type",
    "undefined_getter",
    "undefined_setter",
    "undefined_method",
    "undefined_identifier",
    "uninitialized_non_nullable",
    "missing_required_argument",
    "extra_positional_arguments",
    "type_argument_not_matching_bounds",
    "not_assigned_potentially_non_nullable_local_variable",
    "use_build_context_synchronously",
    "invalid_use_of_visible_for_testing_member",
    "unnecessary_null_comparison",
    "always_require_non_null_named_parameters",
    "invariant_booleans",
    "iterable_contains_unrelated_type",
    "list_remove_unrelated_type",
    "no_duplicate_case_values",
    "unrelated_type_equality_checks",
    "valid_regexps",
    "void_checks",
    "control_flow_in_finally",
    "empty_catches",
    "throw_in_finally",
    "unsafe_html",
    "collection_methods_unrelated_type",
})

# Rules that indicate potential security vulnerabilities
VULNERABILITY_RULES = frozenset({
    "avoid_print",
    "avoid_web_libraries_in_flutter",
    "unsafe_html",
    "avoid_dynamic_calls",
    "avoid_js_rounded_ints",
    "do_not_use_environment",
    "depend_on_referenced_packages",
    "secure_pubspec_urls",
    "no_logic_in_create_state",
})


def classify_issue_type(rule_id: str, severity: str) -> str:
    """
    Classify a Dart analyzer issue into SonarQube issue type.

    Args:
        rule_id: The Dart lint rule identifier (e.g., 'unused_import')
        severity: The Dart severity level (e.g., 'error', 'warning')

    Returns:
        SonarQube issue type: 'BUG', 'VULNERABILITY', or 'CODE_SMELL'
    """
    rule_lower = rule_id.lower()

    # Errors are typically bugs
    if severity.lower() == "error":
        return "BUG"

    if rule_lower in BUG_RULES:
        return "BUG"

    if rule_lower in VULNERABILITY_RULES:
        return "VULNERABILITY"

    # Default: code smell (style issues, unused code, etc.)
    return "CODE_SMELL"


def map_severity(dart_severity: str) -> str:
    """
    Map Dart analyzer severity to SonarQube severity.

    Args:
        dart_severity: Dart severity string

    Returns:
        SonarQube severity string
    """
    return SEVERITY_MAP.get(dart_severity, "MINOR")


# ============================================================================
# Regex Patterns for Parsing
# ============================================================================

# Pattern for flutter analyze output (human-readable):
# "  info • Unused import • lib/main.dart:3:8 • unused_import"
FLUTTER_ANALYZE_PATTERN = re.compile(
    r"^\s*"
    r"(?P<severity>error|warning|info|hint)"
    r"\s+[•·-]\s+"
    r"(?P<message>.+?)"
    r"\s+[•·-]\s+"
    r"(?P<file>[^\s:]+):(?P<line>\d+):(?P<column>\d+)"
    r"\s+[•·-]\s+"
    r"(?P<rule>\S+)"
    r"\s*$",
    re.IGNORECASE,
)

# Pattern for dart analyze --format=machine output:
# "INFO|LINT|UNUSED_IMPORT|lib/main.dart|3|8|12|Unused import."
MACHINE_FORMAT_PATTERN = re.compile(
    r"^(?P<severity>ERROR|WARNING|INFO|HINT)"
    r"\|(?P<type>LINT|STATIC_WARNING|COMPILE_TIME_ERROR|STATIC_TYPE_WARNING|CHECKED_MODE_COMPILE_TIME_ERROR|SYNTACTIC_ERROR|HINT|TODO)"
    r"\|(?P<rule>[^|]+)"
    r"\|(?P<file>[^|]+)"
    r"\|(?P<line>\d+)"
    r"\|(?P<column>\d+)"
    r"\|(?P<length>\d+)"
    r"\|(?P<message>.+)$"
)

# Alternative flutter analyze format (newer versions):
# "  warning - Unused import - lib/main.dart:3:8 - unused_import"
FLUTTER_ANALYZE_ALT_PATTERN = re.compile(
    r"^\s*"
    r"(?P<severity>error|warning|info|hint)"
    r"\s+-\s+"
    r"(?P<message>.+?)"
    r"\s+-\s+"
    r"(?P<file>[^\s:]+):(?P<line>\d+):(?P<column>\d+)"
    r"\s+-\s+"
    r"(?P<rule>\S+)"
    r"\s*$",
    re.IGNORECASE,
)


def parse_flutter_analyze_line(line: str) -> Optional[Dict]:
    """Parse a single line of flutter analyze output."""
    match = FLUTTER_ANALYZE_PATTERN.match(line)
    if not match:
        match = FLUTTER_ANALYZE_ALT_PATTERN.match(line)
    if not match:
        return None

    return {
        "severity": match.group("severity").lower(),
        "message": match.group("message").strip(),
        "file": match.group("file"),
        "line": int(match.group("line")),
        "column": int(match.group("column")),
        "rule": match.group("rule"),
    }


def parse_machine_format_line(line: str) -> Optional[Dict]:
    """Parse a single line of dart analyze --format=machine output."""
    match = MACHINE_FORMAT_PATTERN.match(line)
    if not match:
        return None

    return {
        "severity": match.group("severity").lower(),
        "message": match.group("message").strip(),
        "file": match.group("file"),
        "line": int(match.group("line")),
        "column": int(match.group("column")),
        "rule": match.group("rule"),
    }


def detect_format(lines: List[str]) -> str:
    """
    Auto-detect the input format based on content.

    Returns:
        'machine' for dart analyze --format=machine
        'flutter' for flutter analyze output
        'unknown' if neither format is detected
    """
    for line in lines:
        stripped = line.strip()
        if not stripped:
            continue
        if MACHINE_FORMAT_PATTERN.match(stripped):
            return "machine"
        if FLUTTER_ANALYZE_PATTERN.match(stripped) or FLUTTER_ANALYZE_ALT_PATTERN.match(stripped):
            return "flutter"
    return "unknown"


def normalize_file_path(file_path: str) -> str:
    """
    Normalize file paths to be relative and use forward slashes.

    Strips leading './' and converts backslashes to forward slashes
    for consistent SonarQube reporting.
    """
    normalized = file_path.replace("\\", "/")
    if normalized.startswith("./"):
        normalized = normalized[2:]
    return normalized


def is_generated_file(file_path: str) -> bool:
    """
    Check if a file is auto-generated (should be excluded from analysis).

    Generated files include *.g.dart, *.freezed.dart, *.gr.dart, etc.
    """
    generated_suffixes = (
        ".g.dart",
        ".freezed.dart",
        ".gr.dart",
        ".config.dart",
        ".gen.dart",
        ".mocks.dart",
    )
    return any(file_path.endswith(suffix) for suffix in generated_suffixes)


def parse_input_file(file_path: str) -> Tuple[List[Dict], Dict[str, int]]:
    """
    Parse the analyzer output file and return structured issues.

    Args:
        file_path: Path to the analyzer output file

    Returns:
        Tuple of (issues_list, stats_dict)
    """
    with open(file_path, "r", encoding="utf-8") as f:
        lines = f.readlines()

    detected_format = detect_format(lines)
    print(f"  Detected format: {detected_format}")

    issues = []
    stats = {
        "total_lines": len(lines),
        "parsed": 0,
        "skipped_generated": 0,
        "skipped_unparseable": 0,
        "errors": 0,
        "warnings": 0,
        "infos": 0,
        "hints": 0,
    }

    for line in lines:
        stripped = line.strip()
        if not stripped:
            continue

        # Skip summary lines and non-issue lines
        if stripped.startswith(("Analyzing", "No issues found", "issues found")):
            continue
        if re.match(r"^\d+ issues? found\.", stripped):
            continue

        # Try parsing based on detected format (with fallback)
        parsed = None
        if detected_format == "machine":
            parsed = parse_machine_format_line(stripped)
        if parsed is None:
            parsed = parse_flutter_analyze_line(stripped)
        if parsed is None:
            parsed = parse_machine_format_line(stripped)

        if parsed is None:
            stats["skipped_unparseable"] += 1
            continue

        # Skip generated files
        if is_generated_file(parsed["file"]):
            stats["skipped_generated"] += 1
            continue

        # Update severity stats
        severity_key = parsed["severity"] + "s"
        if severity_key in stats:
            stats[severity_key] += 1

        issues.append(parsed)
        stats["parsed"] += 1

    return issues, stats


def convert_to_sonarqube_format(issues: List[Dict]) -> Dict:
    """
    Convert parsed issues to SonarQube Generic Issue Import JSON format.

    SonarQube Generic Issue Import format specification:
    https://docs.sonarqube.org/latest/analysis/generic-issue/

    Args:
        issues: List of parsed issue dictionaries

    Returns:
        SonarQube-compatible JSON structure
    """
    sonar_issues = []

    for issue in issues:
        sonar_severity = map_severity(issue["severity"])
        issue_type = classify_issue_type(issue["rule"], issue["severity"])
        file_path = normalize_file_path(issue["file"])

        sonar_issue = {
            "engineId": "dart-analyzer",
            "ruleId": issue["rule"],
            "severity": sonar_severity,
            "type": issue_type,
            "primaryLocation": {
                "message": issue["message"],
                "filePath": file_path,
                "textRange": {
                    "startLine": issue["line"],
                    "startColumn": issue["column"] - 1,  # SonarQube uses 0-based columns
                },
            },
        }

        # Add effort estimation based on severity
        effort_map = {
            "CRITICAL": "30min",
            "MAJOR": "15min",
            "MINOR": "10min",
            "INFO": "5min",
        }
        sonar_issue["effortMinutes"] = int(
            effort_map.get(sonar_severity, "10min").replace("min", "")
        )

        sonar_issues.append(sonar_issue)

    return {"issues": sonar_issues}


def print_summary(stats: Dict, output_path: str) -> None:
    """Print a formatted summary of the conversion results."""
    print("\n" + "=" * 60)
    print("  Dart -> SonarQube Conversion Summary")
    print("=" * 60)
    print(f"  Input lines processed:    {stats['total_lines']}")
    print(f"  Issues parsed:            {stats['parsed']}")
    print(f"  Skipped (generated):      {stats['skipped_generated']}")
    print(f"  Skipped (unparseable):    {stats['skipped_unparseable']}")
    print("-" * 60)
    print(f"  Errors (CRITICAL):        {stats['errors']}")
    print(f"  Warnings (MAJOR):         {stats['warnings']}")
    print(f"  Info (MINOR):             {stats['infos']}")
    print(f"  Hints (INFO):             {stats['hints']}")
    print("-" * 60)
    print(f"  Output written to:        {output_path}")
    print("=" * 60 + "\n")


def main() -> int:
    """
    Main entry point for the converter.

    Returns:
        Exit code (0 for success, 1 for error)
    """
    # Argument validation
    if len(sys.argv) < 3:
        print("Usage: python3 dart_to_sonar_converter.py <input_file> <output_file>")
        print()
        print("Arguments:")
        print("  input_file   Path to Dart analyzer output file")
        print("  output_file  Path for SonarQube JSON output")
        print()
        print("Examples:")
        print("  python3 dart_to_sonar_converter.py analysis.txt sonar_issues.json")
        print("  python3 dart_to_sonar_converter.py dart_output.log build/sonar/issues.json")
        return 1

    input_file = sys.argv[1]
    output_file = sys.argv[2]

    # Validate input file exists
    if not os.path.isfile(input_file):
        print(f"Error: Input file not found: {input_file}")
        return 1

    # Check input file is not empty
    if os.path.getsize(input_file) == 0:
        print(f"Warning: Input file is empty: {input_file}")
        # Write empty issues array for SonarQube compatibility
        output_data = {"issues": []}
        os.makedirs(os.path.dirname(output_file) or ".", exist_ok=True)
        with open(output_file, "w", encoding="utf-8") as f:
            json.dump(output_data, f, indent=2)
        print(f"  Empty issues file written to: {output_file}")
        return 0

    print(f"\n  Converting Dart analysis: {input_file}")

    # Parse input
    try:
        issues, stats = parse_input_file(input_file)
    except Exception as e:
        print(f"Error parsing input file: {e}")
        return 1

    # Convert to SonarQube format
    sonar_data = convert_to_sonarqube_format(issues)

    # Ensure output directory exists
    output_dir = os.path.dirname(output_file)
    if output_dir:
        os.makedirs(output_dir, exist_ok=True)

    # Write output
    try:
        with open(output_file, "w", encoding="utf-8") as f:
            json.dump(sonar_data, f, indent=2, ensure_ascii=False)
    except Exception as e:
        print(f"Error writing output file: {e}")
        return 1

    # Print summary
    print_summary(stats, output_file)

    return 0


if __name__ == "__main__":
    sys.exit(main())
