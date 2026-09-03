# MoneyPrinterTurbo 💸

Dây chuyền lắp ráp video ngắn tự động: đưa chủ đề → tự viết kịch bản, bốc hình,
đọc lời, gắn phụ đề, chèn nhạc, xuất file hoàn chỉnh. Tên nghe "in tiền" chứ
việc nó làm chỉ là tay chân — ý tưởng và góc nhìn vẫn phải do bạn nghĩ.

- GitHub: <https://github.com/harry0703/MoneyPrinterTurbo>
- Giấy phép: MIT · >120.000 sao · >18.000 fork · cập nhật liên tục
- Yêu cầu: Python 3.11+, **không cần GPU**

## Có gì trong repo con này

```
moneyprinterturbo/
├── README.md    # File này — tổng quan & quick start
├── INSTALL.md   # Hướng dẫn cài đặt chi tiết (Việt hoá)
└── setup.sh     # Script tự động: clone repo gốc + cài dependency qua uv
```

Script gốc của MoneyPrinterTurbo (backend + WebUI + CLI) **không** được vendor
thẳng vào đây — riêng thư mục `resource/` (font + nhạc nền) của nó đã hơn
190 MB, đưa vào git của repo notes này thì quá cồng kềnh. Thay vào đó
`setup.sh` sẽ `git clone` bản mới nhất về `moneyprinterturbo/app/`
(thư mục này đã được `.gitignore`, không commit).

## Cài nhanh

```bash
cd moneyprinterturbo
./setup.sh
cd app
source .venv/bin/activate      # hoặc: uv run ...

# Bản Web UI (Streamlit)
sh webui.sh          # mac/linux
# hoặc: webui.bat     # Windows

# Bản API (FastAPI, có Swagger UI ở /docs)
python main.py

# Bản CLI
python cli.py --help
```

Xem hướng dẫn đầy đủ (config API key, 4 ngõ điều khiển, Windows portable,
Google Colab...) trong [INSTALL.md](./INSTALL.md).

## 6 bước dây chuyền

1. **Kịch bản** — gọi API (OpenAI, Claude, Gemini, DeepSeek, Qwen...) hoặc chạy
   local qua Ollama.
2. **Hình ảnh** — tự rút từ khoá, kéo clip từ Pexels/Pixabay (miễn phí).
3. **Giọng đọc** — Edge TTS, miễn phí, không cần API key.
4. **Phụ đề & nhạc nền** — tự gắn.
5. **Render** — FFmpeg, xuất dọc/ngang/vuông tuỳ ý.
6. **Điều khiển** qua Web UI, API, CLI, hoặc giao cho Agent tự chạy.

> ⚠️ Tool có tính năng đăng thẳng lên TikTok/IG/Shorts. Tiện nhưng lạm dụng là
> đường ngắn nhất biến kênh thành bãi spam phân phối hàng loạt — dùng có kiểm
> soát.
