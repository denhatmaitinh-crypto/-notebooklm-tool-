#!/usr/bin/env bash
#
# Script cài đặt notebooklm-py: tạo virtualenv, cài thư viện và tải Chromium.
# Cách dùng:  ./setup.sh
#
set -euo pipefail

VENV_DIR=".venv"
PYTHON_BIN="${PYTHON_BIN:-python3}"

echo "==> Kiểm tra Python..."
if ! command -v "$PYTHON_BIN" >/dev/null 2>&1; then
  echo "❌ Không tìm thấy '$PYTHON_BIN'. Hãy cài Python 3.10+ trước." >&2
  exit 1
fi

PY_VER="$("$PYTHON_BIN" -c 'import sys; print("%d.%d" % sys.version_info[:2])')"
echo "    Python $PY_VER"
"$PYTHON_BIN" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3,10) else 1)' || {
  echo "❌ Cần Python 3.10 trở lên (đang dùng $PY_VER)." >&2
  exit 1
}

echo "==> Tạo môi trường ảo tại $VENV_DIR ..."
if [ ! -d "$VENV_DIR" ]; then
  "$PYTHON_BIN" -m venv "$VENV_DIR"
fi
# shellcheck disable=SC1091
source "$VENV_DIR/bin/activate"

echo "==> Nâng cấp pip..."
python -m pip install --upgrade pip >/dev/null

echo "==> Cài đặt dependency từ requirements.txt..."
pip install -r requirements.txt

echo "==> Tải Chromium cho Playwright (~170 MB, có thể mất 30-90 giây, không có progress bar)..."
playwright install chromium

echo
echo "✅ Hoàn tất! Các bước tiếp theo:"
echo "   1) source $VENV_DIR/bin/activate"
echo "   2) notebooklm login"
echo "   3) notebooklm auth check --test --json"
echo "   4) python examples/01_quickstart.py"
