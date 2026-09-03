# Hướng dẫn cài đặt MoneyPrinterTurbo

Tài liệu này hướng dẫn cài đặt và cấu hình
[`MoneyPrinterTurbo`](https://github.com/harry0703/MoneyPrinterTurbo) chi tiết bằng tiếng Việt.

## 1. Yêu cầu hệ thống

| Thành phần | Yêu cầu |
|------------|---------|
| Python     | 3.11 trở lên |
| Hệ điều hành | Windows, macOS, Linux |
| GPU        | **Không cần** — chạy CPU vẫn được |
| Dung lượng | ~200 MB (font + nhạc nền có sẵn trong repo gốc) |
| Mạng       | Internet — gọi API kịch bản (LLM), API kho hình (Pexels/Pixabay), Edge TTS |

Kiểm tra phiên bản Python:

```bash
python3 --version
```

## 2. Cài đặt tự động (khuyên dùng — mac/Linux)

Script `setup.sh` trong repo con này lo toàn bộ: clone repo gốc, cài
[`uv`](https://github.com/astral-sh/uv) nếu chưa có, cài dependency, và tạo sẵn
`config.toml` từ file mẫu.

```bash
cd moneyprinterturbo
./setup.sh
```

Sau khi chạy xong, code app nằm ở `moneyprinterturbo/app/` (đã gitignore, không
dính vào repo notes này).

## 3. Cài đặt thủ công

### 3.1. Mac / Linux — qua uv

```bash
git clone https://github.com/harry0703/MoneyPrinterTurbo.git app
cd app
curl -LsSf https://astral.sh/uv/install.sh | sh   # nếu chưa có uv
uv sync
cp config.example.toml config.toml
```

### 3.2. Windows — bản đóng gói (portable)

1. Vào [Releases](https://github.com/harry0703/MoneyPrinterTurbo/releases/latest),
   tải bản `.zip` portable mới nhất.
2. Giải nén, bấm file khởi chạy — không cần cài Python riêng.

### 3.3. Google Colab — vọc thử nhanh, không cần máy cài gì

Mở `docs/MoneyPrinterTurbo.ipynb` trong repo gốc bằng Google Colab, chạy theo
từng cell (cần API key kịch bản + kho hình như bước 4 dưới).

## 4. Cấu hình API key

Toàn bộ cấu hình nằm trong **`config.toml`** (không dùng `.env`). Copy từ mẫu:

```bash
cp config.example.toml config.toml
```

Mở `config.toml`, điền tối thiểu 2 nhóm key để chạy được (mọi nhóm khác đều
optional):

| Nhóm | Biến | Lấy key ở đâu |
|------|------|----------------|
| **Kịch bản (LLM)** — chọn 1 provider, ví dụ Moonshot/Kimi | `moonshot_api_key` (hoặc `openai_api_key`, `deepseek_api_key`, `qwen_api_key`, `gemini_api_key`, `anthropic_api_key`...) | Xem comment ngay trên từng dòng trong `config.toml` |
| **Kho hình** — chọn 1, ví dụ Pexels | `pexels_api_keys = ["..."]` | <https://www.pexels.com/api/> (miễn phí) |

Giọng đọc (Edge TTS) và phụ đề (Edge) **không cần key** — chạy được ngay.
Nhạc nền có sẵn trong `resource/songs/`.

Nhớ chỉnh `llm_provider = "..."` khớp với provider đã điền key, và
`video_source = "pexels"` (hoặc `"pixabay"`) khớp với kho hình đã điền key.

## 5. Chạy thử — 4 ngõ điều khiển

```bash
cd app
source .venv/bin/activate      # (setup.sh đã tạo venv qua uv)

# A. Web UI (Streamlit) — dễ dùng nhất khi mới bắt đầu
sh webui.sh                    # mac/linux
webui.bat                      # Windows
# Mặc định mở tại http://localhost:8501

# B. API (FastAPI) — cắm vào n8n/automation
python main.py
# Swagger UI: http://localhost:8080/docs

# C. CLI
python cli.py --help

# D. Agent tự chạy (Claude Code, Codex...)
# Repo gốc có sẵn skill/tài liệu trong app/../docs/skill — trỏ agent đọc README
# của app rồi để nó gọi API/CLI theo kịch bản đã có sẵn.
```

## 6. Docker (tuỳ chọn)

```bash
cd app
docker compose up          # CPU
docker compose -f docker-compose.gpu.yml up   # nếu có GPU, tăng tốc Whisper
```

## 7. Lỗi thường gặp

| Triệu chứng | Cách xử lý |
|-------------|------------|
| `uv: command not found` | `curl -LsSf https://astral.sh/uv/install.sh \| sh` rồi mở lại terminal. |
| Python < 3.11 | Nâng cấp Python; MoneyPrinterTurbo yêu cầu 3.11+. |
| Không tìm thấy `ffmpeg` | Bình thường app tự tải; nếu lỗi, tải thủ công tại <https://www.gyan.dev/ffmpeg/builds/> rồi set `ffmpeg_path` trong `config.toml`. |
| Video không có hình | Chưa điền `pexels_api_keys`/`pixabay_api_keys`, hoặc `video_source` không khớp key đã điền. |
| Kịch bản không sinh ra | Kiểm tra lại `llm_provider` có khớp tên provider đã điền key trong `config.toml` không. |
| Muốn đăng thẳng TikTok/IG/YouTube | Bật `upload_post_enabled = true` + điền key từ <https://upload-post.com/> — dùng có kiểm soát, đừng spam. |
