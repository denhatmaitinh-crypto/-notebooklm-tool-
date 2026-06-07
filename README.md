# notebooklm-tool

Bộ công cụ và script mẫu để làm việc với **Google NotebookLM** thông qua thư viện
[`notebooklm-py`](https://github.com/teng-lin/notebooklm-py) — một thư viện Python (không
chính thức) cho phép truy cập đầy đủ tính năng của NotebookLM qua **Python**, **CLI** và các
**AI agent** (Claude Code, Codex, ...).

> ⚠️ Đây là thư viện *không chính thức*. Nó tự động hóa NotebookLM bằng cách điều khiển trình
> duyệt (Playwright) với tài khoản Google của bạn. Hãy dùng tài khoản của chính bạn và tuân thủ
> điều khoản dịch vụ của Google.

## Có gì trong repo này

```
.
├── README.md                  # File này — tổng quan & quick start
├── INSTALL.md                 # Hướng dẫn cài đặt chi tiết (Việt hoá)
├── requirements.txt           # Khai báo dependency
├── setup.sh                   # Script cài đặt tự động (venv + pip + playwright)
├── .env.example               # Mẫu biến môi trường
├── .gitignore
└── examples/                  # Script mẫu
    ├── 01_quickstart.py        # Tạo notebook, thêm nguồn, hỏi đáp
    ├── 02_generate_artifacts.py# Tạo audio/quiz/flashcards rồi tải về
    ├── 03_research_workflow.py # Quy trình nghiên cứu nhiều nguồn
    └── cli_cheatsheet.sh       # Tổng hợp lệnh CLI hay dùng
```

## Cài nhanh

```bash
# 1. Chạy script cài đặt (tạo venv, cài notebooklm-py[browser] + Chromium)
./setup.sh

# 2. Kích hoạt môi trường ảo
source .venv/bin/activate

# 3. Đăng nhập Google (mở trình duyệt)
notebooklm login

# 4. Kiểm tra đăng nhập
notebooklm auth check --test --json
```

Xem hướng dẫn đầy đủ trong [INSTALL.md](./INSTALL.md).

## Dùng thử CLI

```bash
notebooklm create "Nghiên cứu của tôi"
notebooklm use <notebook_id>
notebooklm source add "https://vi.wikipedia.org/wiki/Trí_tuệ_nhân_tạo"
notebooklm ask "Tóm tắt các ý chính giúp tôi"
notebooklm generate audio "phong cách gần gũi, tiếng Việt" --wait
notebooklm download audio ./podcast.mp3
```

## Dùng thử Python API

```bash
source .venv/bin/activate
python examples/01_quickstart.py
```

## Yêu cầu

- Python **3.10+** (repo này đã test với 3.11)
- Kết nối Internet, tài khoản Google có quyền dùng NotebookLM
- ~170 MB dung lượng cho Chromium (Playwright)

## Tài liệu tham khảo

- GitHub: <https://github.com/teng-lin/notebooklm-py>
- PyPI: <https://pypi.org/project/notebooklm-py/>
- API Python: <https://github.com/teng-lin/notebooklm-py/blob/main/docs/python-api.md>
