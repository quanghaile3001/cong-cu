# Ghi chú làm việc – Công cụ

> File này tóm tắt các cuộc trò chuyện với Claude để máy khác (hoặc chat mới) nắm lại bối cảnh.
> **Không ghi mật khẩu, token hay API key vào đây.** Giờ ghi theo giờ Việt Nam.

## 02/12/2026 (làm trên máy Windows)

### Đồng bộ tất cả dự án với GitHub bằng 1 lần bấm
- Tạo repo private **quanghaile3001/cong-cu**, nằm cùng chỗ với các thư mục dự án (`D:\Documents\Claude\` trên Windows, `~/Documents/Claude/` trên Mac).
- **Windows:** bấm đúp `dong-bo.bat`. **Mac:** bấm đúp `dong-bo.command`. Chỉ xem tình trạng (Windows): `dong-bo.bat -ChiXem`.
- Mỗi dự án, script làm lần lượt: lưu thay đổi (commit "Cập nhật từ máy … lúc …") → kéo bản mới (`pull --rebase`) → đẩy lên GitHub.
- **Tự bảo vệ:**
  - Nếu thay đổi có file tên giống `.env`, `secret`, `credential`, `apikey` thì bỏ qua dự án đó và báo ⚠.
  - Nếu kéo về bị xung đột thì huỷ thao tác, giữ nguyên máy và báo ⚠ để nhờ Claude xử lý.
- Ghi chú kỹ thuật: `dong-bo.ps1` phải lưu dạng UTF-8 có BOM (PowerShell 5.1 mới đọc đúng tiếng Việt); `dong-bo.command` đã đặt quyền chạy ngay trong git.

### 8 dự án đang đồng bộ
| Repo GitHub | Thư mục |
|---|---|
| cong-cu | Cong cu |
| la-home | La Home |
| palm-city | Palm City |
| di-dong-viet | Di Động Việt |
| fado | Fado |
| tudo-edu | Tudo edu |
| tro-ly-ao | Tro ly ao |
| generic | Generic |

- Đã xoá thư mục trùng `D:\Documents\Claude\tro-ly-ao` (bản clone thừa của "Tro ly ao").
- Kiểm tra lúc ~02:44 ngày 02/12: cả 7 dự án khớp với GitHub.
- Tối 02/12 đã kéo về các thay đổi làm trên MacBook (GHI-CHU.md của Di Động Việt, La Home, Palm City, Tudo edu; file mới của Palm City, La Home).

### MacBook
- Hướng dẫn cài 1 lần: **HUONG-DAN-MAC.md** (cách nhanh: dán đoạn yêu cầu cho Claude Code trên Mac làm hộ).
- File `.env` của Di Động Việt **không** có trên GitHub – chép bằng USB nếu cần.

### Câu hỏi đã trả lời (để khỏi hỏi lại)
- **Task hẹn giờ của Claude Code (ads)** chạy trên máy tính, nên máy tắt thì task không chạy; GitHub chỉ lưu code. Muốn chạy khi tắt máy thì phải dùng routine trên cloud.
- Đã tính cho máy tự thức dậy để chạy task, nhưng **huỷ, không làm**; cài đặt nguồn điện không thay đổi gì.
