# Hướng dẫn cài đặt notebooklm-py

Tài liệu này hướng dẫn cài đặt và cấu hình [`notebooklm-py`](https://github.com/teng-lin/notebooklm-py)
chi tiết bằng tiếng Việt.

## 1. Yêu cầu hệ thống

| Thành phần | Yêu cầu |
|------------|---------|
| Python     | 3.10 trở lên (khuyến nghị 3.11/3.12) |
| Hệ điều hành | Linux, macOS, Windows |
| Dung lượng | ~170 MB cho Chromium (Playwright) |
| Mạng       | Internet + tài khoản Google dùng được NotebookLM |

Kiểm tra phiên bản Python:

```bash
python3 --version
```

## 2. Cài đặt tự động (khuyên dùng)

Repo đã có sẵn script `setup.sh` lo toàn bộ: tạo virtualenv, cài thư viện và tải Chromium.

```bash
./setup.sh
source .venv/bin/activate
```

## 3. Cài đặt thủ công

### 3.1. Tạo môi trường ảo

```bash
python3 -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
python -m pip install --upgrade pip
```

### 3.2. Cài thư viện

Có 2 hồ sơ cài đặt:

**A. Dùng CLI / AI agent (đầy đủ, có Playwright):**

```bash
pip install "notebooklm-py[browser]"
playwright install chromium
```

> `playwright install chromium` tải ~170 MB, mất 30–90 giây và **không có thanh tiến trình** —
> cứ kiên nhẫn đợi.

**B. Chỉ dùng như thư viện (không cần Playwright/Chromium):**

```bash
pip install notebooklm-py
```

Các "extras" có thể dùng: `browser`, `cookies`, `markdown`, `all`, `dev`. Ví dụ cài full:

```bash
pip install "notebooklm-py[all]"
```

Hoặc cài qua file khai báo của repo:

```bash
pip install -r requirements.txt
```

## 4. Đăng nhập (xác thực)

NotebookLM không có API khoá công khai, nên `notebooklm-py` đăng nhập bằng tài khoản Google
của bạn qua trình duyệt và lưu phiên lại để tái sử dụng.

### 4.1. Đăng nhập tiêu chuẩn

```bash
notebooklm login          # Mở trình duyệt để đăng nhập Google
```

### 4.2. Các phương án khác

```bash
# Dùng Microsoft Edge (hữu ích khi tổ chức bắt SSO qua Edge)
notebooklm login --browser msedge

# Tái sử dụng cookie từ trình duyệt đang dùng
notebooklm login --browser-cookies chrome

# Chỉ định đúng profile Chrome
notebooklm login --browser-cookies 'chrome::Profile 1'
```

### 4.3. Kiểm tra & xử lý sự cố xác thực

```bash
notebooklm auth check --test            # Thử gọi thật để xác nhận phiên còn sống
notebooklm auth check --test --json     # Dạng JSON (tiện cho script)
notebooklm auth refresh --quiet         # Làm mới phiên
notebooklm auth inspect --browser 'chrome::Profile 1'
```

## 5. Cấu hình biến môi trường (tuỳ chọn)

Sao chép file mẫu và chỉnh theo nhu cầu:

```bash
cp .env.example .env
```

Các script mẫu trong `examples/` sẽ tự nạp `.env` nếu có (qua `python-dotenv`).

## 6. Tích hợp làm Skill cho Claude Code

```bash
notebooklm skill install
# hoặc
npx skills add teng-lin/notebooklm-py
```

## 7. Kiểm tra cài đặt nhanh

```bash
notebooklm --help
notebooklm auth check --test --json
python examples/01_quickstart.py     # cần đã login trước
```

## 8. Lỗi thường gặp

| Triệu chứng | Cách xử lý |
|-------------|------------|
| `playwright: command not found` | Chưa cài extra `browser`. Chạy `pip install "notebooklm-py[browser]"` rồi `playwright install chromium`. |
| Treo khi `playwright install chromium` | Bình thường — không có progress bar, đợi tới 90 giây. |
| `auth check` báo hết hạn | Chạy lại `notebooklm login` hoặc `notebooklm auth refresh`. |
| Python < 3.10 | Nâng cấp Python; thư viện yêu cầu 3.10+. |
| Chạy trên server không có màn hình | Dùng `--browser-cookies` để mượn cookie, hoặc login ở máy có GUI rồi copy phiên. |
