#!/usr/bin/env bash
# Termal Easy Pair — one-shot host setup. No daemon, no Termal servers.
#
#   curl -fsSL https://raw.githubusercontent.com/0xCardiE/Termal-QR/main/pair.sh | bash
#
# Needs curl + python3 (macOS and most Linux already have both). No pip, no brew.
set -euo pipefail

PAIR_PY_URL="${TERMAL_PAIR_URL:-https://raw.githubusercontent.com/0xCardiE/Termal-QR/main/termal-pair.py}"

if ! command -v python3 >/dev/null 2>&1; then
  echo "Termal Easy Pair needs python3 (stdlib only — nothing to pip install)." >&2
  echo "  macOS:  xcode-select --install" >&2
  echo "  Debian: sudo apt install python3" >&2
  exit 1
fi

_here=""
if [[ -n "${BASH_SOURCE[0]:-}" && "${BASH_SOURCE[0]}" != "-" && "${BASH_SOURCE[0]}" != "bash" ]]; then
  _here="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
fi
if [[ -n "$_here" && -f "$_here/termal-pair.py" ]]; then
  exec python3 "$_here/termal-pair.py"
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "Need curl to download the pairing script from GitHub." >&2
  exit 1
fi

tmp="$(mktemp "${TMPDIR:-/tmp}/termal-pair.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
# GitHub raw caches ~5 minutes. Bust so a just-pushed termal-pair.py is used.
_sep='?'
[[ "$PAIR_PY_URL" == *'?'* ]] && _sep='&'
curl -fsSL "${PAIR_PY_URL}${_sep}_=$(date +%s)" -o "$tmp"
python3 "$tmp"
