#!/usr/bin/env bash
# Lucas Vancina research project. Updated by Codex.
# Original command:
# cmake -B build/ -DASN1C_EXEC_PATH=/opt/asn1c/bin/asn1c -DXAPP_DB=SQLITE3_XAPP

set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

cmake -S "$repo_dir" -B "$repo_dir/build" -G 'Unix Makefiles' \
  -DCMAKE_BUILD_TYPE=Debug \
  -DE2AP_VERSION=E2AP_V2 \
  -DKPM_VERSION=KPM_V2_03 \
  -DASN1C_EXEC_PATH=/opt/asn1c/bin/asn1c \
  -DXAPP_DB=SQLITE3_XAPP

cmake --build "$repo_dir/build" --parallel "${JOBS:-8}"
