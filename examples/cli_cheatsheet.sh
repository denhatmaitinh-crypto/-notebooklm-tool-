#!/usr/bin/env bash
#
# Tổng hợp lệnh CLI notebooklm hay dùng (cheat sheet).
# Đây là tài liệu tham khảo — đọc và chạy từng lệnh, ĐỪNG chạy cả file một lúc.
#
# Trước tiên: source .venv/bin/activate && notebooklm login

# ---------- Xác thực ----------
notebooklm login                              # Đăng nhập Google
notebooklm login --browser msedge             # Đăng nhập qua Edge (SSO)
notebooklm login --browser-cookies chrome     # Mượn cookie từ Chrome
notebooklm auth check --test                  # Kiểm tra phiên còn sống
notebooklm auth check --test --json           # Dạng JSON cho script
notebooklm auth refresh --quiet               # Làm mới phiên

# ---------- Quản lý notebook ----------
notebooklm create "Nghiên cứu của tôi"        # Tạo notebook -> trả về id
notebooklm use <notebook_id>                  # Đặt notebook đang làm việc

# ---------- Thêm nguồn ----------
notebooklm source add "https://example.com"   # Thêm nguồn từ URL
notebooklm source add "./document.pdf"        # Thêm nguồn từ file

# ---------- Hỏi đáp ----------
notebooklm ask "Các chủ đề chính là gì?"
notebooklm ask --prompt-file ./cau_hoi.txt    # Đọc câu hỏi từ file

# ---------- Tạo nội dung (artifact) ----------
notebooklm generate audio "phong cách cuốn hút" --wait
notebooklm generate video --style whiteboard --wait
notebooklm generate quiz --difficulty hard
notebooklm generate flashcards --quantity more
notebooklm generate slide-deck
notebooklm generate mind-map

# ---------- Tải artifact về ----------
notebooklm download audio ./podcast.mp3
notebooklm download quiz --format markdown ./quiz.md
notebooklm download flashcards --format json ./cards.json

# ---------- Tích hợp agent ----------
notebooklm skill install                      # Cài làm skill cho Claude Code
