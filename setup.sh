#!/usr/bin/env bash
# scripts-i8br
set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  cat <<EOF
usage: $(basename "$0") [options]

  -h, --help     show this help
  -v, --verbose  verbose output
EOF
}

main() {
  local verbose=0
  while [[ $# -gt 0 ]]; do
    case "$1" in
      -h|--help) usage; return 0 ;;
      -v|--verbose) verbose=1; shift ;;
      *) echo "unknown option: $1" >&2; usage; return 1 ;;
    esac
  done

  [[ $verbose -eq 1 ]] && echo "running from $SCRIPT_DIR"
  echo ok
}

main "$@"
