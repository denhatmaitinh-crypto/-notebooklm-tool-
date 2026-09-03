#!/usr/bin/env bash
#
# Script cài đặt MoneyPrinterTurbo: clone repo gốc về ./app, cài uv nếu chưa
# có, cài dependency qua uv sync, và tạo config.toml từ file mẫu.
# Cách dùng:  ./setup.sh
#
set -euo pipefail

REPO_URL="https://github.com/harry0703/MoneyPrinterTurbo.git"
APP_DIR="app"

echo "==> Kiểm tra Python..."
PYTHON_BIN="${PYTHON_BIN:-python3}"
if ! command -v "$PYTHON_BIN" >/dev/null 2>&1; then
  echo "❌ Không tìm thấy '$PYTHON_BIN'. Hãy cài Python 3.11+ trước." >&2
  exit 1
fi

PY_VER="$("$PYTHON_BIN" -c 'import sys; print("%d.%d" % sys.version_info[:2])')"
echo "    Python $PY_VER"
"$PYTHON_BIN" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3,11) else 1)' || {
  echo "❌ Cần Python 3.11 trở lên (đang dùng $PY_VER)." >&2
  exit 1
}

echo "==> Kiểm tra Git..."
if ! command -v git >/dev/null 2>&1; then
  echo "❌ Không tìm thấy 'git'. Hãy cài git trước." >&2
  exit 1
fi

if [ -d "$APP_DIR/.git" ]; then
  echo "==> Đã có $APP_DIR — pull bản mới nhất..."
  git -C "$APP_DIR" pull --ff-only
else
  echo "==> Clone MoneyPrinterTurbo về $APP_DIR ..."
  git clone --depth 1 "$REPO_URL" "$APP_DIR"
fi

cd "$APP_DIR"

echo "==> Kiểm tra uv..."
if ! command -v uv >/dev/null 2>&1; then
  echo "    Chưa có uv, đang cài..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
fi

echo "==> Cài dependency qua uv sync (tạo .venv)..."
uv sync

if [ ! -f "config.toml" ]; then
  echo "==> Tạo config.toml từ config.example.toml..."
  cp config.example.toml config.toml
  echo "    ⚠️  Nhớ mở app/config.toml điền API key kịch bản (LLM) + kho hình"
  echo "        (Pexels/Pixabay) trước khi chạy — xem INSTALL.md mục 4."
else
  echo "==> config.toml đã tồn tại, giữ nguyên."
fi

echo
echo "✅ Hoàn tất! Các bước tiếp theo:"
echo "   1) cd $APP_DIR"
echo "   2) source .venv/bin/activate"
echo "   3) sửa config.toml (API key kịch bản + kho hình)"
echo "   4) sh webui.sh   # hoặc: python main.py / python cli.py --help"
