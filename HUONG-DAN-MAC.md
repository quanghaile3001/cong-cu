# Hướng dẫn cài đặt trên MacBook (làm 1 lần)

Mục tiêu: trên MacBook có đủ các dự án giống máy Windows, và bấm một nút là đồng bộ với GitHub.

Bạn có thể làm theo **Cách nhanh** (nhờ Claude làm hộ) hoặc **Cách tự làm** (từng bước).

---

## Cách nhanh: nhờ Claude Code trên Mac làm hộ

1. Mở app **Claude** trên Mac → tab **Code** → chọn thư mục `Documents` làm thư mục làm việc.
2. Copy nguyên đoạn dưới đây, dán vào ô chat rồi gửi:

```
Mình không phải lập trình viên, hãy làm giúp mình từng bước và giải thích ngắn bằng tiếng Việt:
1. Kiểm tra máy đã có git và GitHub CLI (gh) chưa, chưa có thì cài.
2. Kiểm tra gh đã đăng nhập tài khoản GitHub quanghaile3001 chưa, chưa thì hướng dẫn mình đăng nhập.
3. Tạo thư mục ~/Documents/Claude rồi clone các repo private sau vào đó, ĐÚNG tên thư mục như sau:
   - quanghaile3001/cong-cu      -> "Cong cu"
   - quanghaile3001/la-home      -> "La Home"
   - quanghaile3001/palm-city    -> "Palm City"
   - quanghaile3001/di-dong-viet -> "Di Động Việt"
   - quanghaile3001/fado         -> "Fado"
   - quanghaile3001/tudo-edu     -> "Tudo edu"
   - quanghaile3001/tro-ly-ao    -> "Tro ly ao"
   - quanghaile3001/generic      -> "Generic"
4. Đảm bảo file "Cong cu/dong-bo.command" chạy được (bấm đúp được).
5. Chạy thử dong-bo.command và báo kết quả cho mình.
```

3. Khi Claude hỏi xin phép chạy lệnh thì bấm **Cho phép**. Khi cần đăng nhập GitHub, trình duyệt sẽ mở ra, bạn đăng nhập và bấm **Authorize**.

Xong thì chuyển xuống mục **Sau khi cài xong** ở cuối.

---

## Cách tự làm (từng bước)

### Bước 1. Mở Terminal
Bấm **Cmd + Space**, gõ `Terminal`, nhấn Enter. Mỗi lệnh bên dưới: copy, dán vào Terminal, nhấn Enter, chờ chạy xong mới làm lệnh tiếp.

### Bước 2. Cài Homebrew (công cụ cài phần mềm cho Mac)
Bỏ qua nếu đã có (gõ `brew --version` thấy số phiên bản là có rồi).

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- Nó sẽ hỏi **mật khẩu máy Mac** (gõ không hiện ký tự, cứ gõ rồi Enter).
- Cuối cùng nếu nó in ra dòng "Next steps" với 2 lệnh `echo ... >> ~/.zprofile` và `eval ...` thì copy chạy nốt 2 lệnh đó.

### Bước 3. Cài git và GitHub CLI
```
brew install git gh
```

### Bước 4. Đăng nhập GitHub
```
gh auth login
```
Chọn lần lượt (dùng phím mũi tên + Enter):
- **GitHub.com**
- **HTTPS**
- **Yes** (Authenticate Git with your GitHub credentials)
- **Login with a web browser**

Terminal hiện một mã 8 ký tự → nhấn Enter → trình duyệt mở ra → đăng nhập tài khoản **quanghaile3001** → dán mã → **Authorize**.

### Bước 5. Tải các dự án về
Copy cả khối này, dán một lần:

```
mkdir -p ~/Documents/Claude && cd ~/Documents/Claude
gh repo clone quanghaile3001/cong-cu "Cong cu"
gh repo clone quanghaile3001/la-home "La Home"
gh repo clone quanghaile3001/palm-city "Palm City"
gh repo clone quanghaile3001/di-dong-viet "Di Động Việt"
gh repo clone quanghaile3001/fado "Fado"
gh repo clone quanghaile3001/tudo-edu "Tudo edu"
gh repo clone quanghaile3001/tro-ly-ao "Tro ly ao"
gh repo clone quanghaile3001/generic "Generic"
chmod +x "Cong cu/dong-bo.command"
open .
```

Cửa sổ Finder sẽ mở thư mục `Documents/Claude` với đủ các dự án.

---

## Sau khi cài xong

### Đồng bộ hằng ngày
Bấm đúp **`Documents/Claude/Cong cu/dong-bo.command`**
- Lần đầu macOS có thể chặn: **chuột phải** vào file → **Open** → **Open**.
- Làm **khi bắt đầu** làm việc và **khi làm xong** (giống bên Windows bấm `dong-bo.bat`).
- Nếu báo ⚠ ở dự án nào thì nhờ Claude: "xử lý xung đột đồng bộ ở dự án ...".

### File bí mật không có trên GitHub (cần tự chép)
Dự án **Di Động Việt** có file `.env` chứa key Google Ads / Facebook Ads. File này **cố ý không đưa lên GitHub** để an toàn.
Nếu cần chạy công cụ quảng cáo trên Mac: chép file `D:\Documents\Claude\Di Động Việt\.env` từ máy Windows sang
`Documents/Claude/Di Động Việt/.env` trên Mac bằng **USB** (không gửi qua chat, email hay Zalo).

### Lưu ý
- Không nên sửa **cùng một dự án trên cả 2 máy** mà chưa đồng bộ, dễ bị xung đột.
- Máy nào cũng phải đăng nhập đúng tài khoản GitHub **quanghaile3001**.
