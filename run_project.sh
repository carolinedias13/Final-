#!/usr/bin/env bash
# Run the Python implementation, or both implementations when R is available.

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-python}"
OUTPUT_DIR="${2:-${PROJECT_DIR}/results}"

usage() {
  cat <<'EOF'
Usage: ./run_project.sh [python|r|both] [output-directory]

Examples:
  ./run_project.sh python
  ./run_project.sh both results
EOF
}

if [[ "$MODE" == "-h" || "$MODE" == "--help" ]]; then
  usage
  exit 0
fi

case "$MODE" in
  python)
    python3 "${PROJECT_DIR}/Python Code" \
      --input "${PROJECT_DIR}/observed_cottontails.csv" \
      --output-dir "${OUTPUT_DIR}"
    ;;
  r)
    if ! command -v Rscript >/dev/null 2>&1; then
      echo "Rscript is not installed." >&2
      exit 127
    fi
    Rscript "${PROJECT_DIR}/R- Code" \
      "${PROJECT_DIR}/observed_cottontails.csv" \
      "${OUTPUT_DIR}"
    ;;
  both)
    python3 "${PROJECT_DIR}/Python Code" \
      --input "${PROJECT_DIR}/observed_cottontails.csv" \
      --output-dir "${OUTPUT_DIR}"
    if command -v Rscript >/dev/null 2>&1; then
      Rscript "${PROJECT_DIR}/R- Code" \
        "${PROJECT_DIR}/observed_cottontails.csv" \
        "${OUTPUT_DIR}"
    else
      echo "Rscript was not found; Python results were completed."
    fi
    ;;
  *)
    echo "Unknown mode: ${MODE}" >&2
    usage >&2
    exit 2
    ;;
esac
