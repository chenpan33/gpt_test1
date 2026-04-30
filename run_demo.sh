#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-mock}"

if [[ "$MODE" == "real" ]]; then
  python3 -m pip install -r requirements.txt
  python3 demo.py --mode real --verify
else
  python3 demo.py --mode mock --verify
fi
