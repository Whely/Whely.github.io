#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
script_win="$(cygpath -w "$script_dir/new-post.ps1")"

exec powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$script_win" "$@"
