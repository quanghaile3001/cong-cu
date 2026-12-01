# Công cụ

## Đồng bộ tất cả dự án với GitHub
Bấm một lần: lưu thay đổi trên máy → kéo bản mới từ GitHub → đẩy lên GitHub, cho **mọi dự án** nằm cùng thư mục với thư mục `Cong cu`.

- **Windows:** bấm đúp `dong-bo.bat`
- **MacBook:** bấm đúp `dong-bo.command`
- Chỉ xem tình trạng, không thay đổi gì (Windows): chạy `dong-bo.bat -ChiXem`

Dùng khi **bắt đầu** và khi **làm xong** việc trên mỗi máy.
Nếu báo ⚠ (xung đột hoặc có file chứa mật khẩu/API key) thì nhờ Claude xử lý dự án đó.

## Cài trên máy mới
Thư mục `Cong cu` phải nằm **cùng chỗ** với các thư mục dự án, ví dụ:

```
Claude/
├── Cong cu/
├── La Home/
├── Palm City/
└── ...
```

Trên MacBook: xem hướng dẫn đầy đủ trong file **HUONG-DAN-MAC.md**. Tóm tắt: mở Terminal ở thư mục chứa các dự án rồi chạy:

```
gh repo clone quanghaile3001/cong-cu "Cong cu"
```

Lần đầu bấm `dong-bo.command`, nếu macOS chặn thì: chuột phải vào file → **Open** → **Open**.
