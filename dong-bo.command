#!/bin/bash
# Đồng bộ TẤT CẢ dự án trong thư mục này với GitHub (bản cho MacBook)
# Bấm đúp file này. Lần đầu nếu macOS chặn: chuột phải -> Open -> Open.
cd "$(dirname "$0")/.."   # thư mục chứa tất cả dự án (ngay trên thư mục Cong cu)
LUC=$(date '+%d/%m/%Y %H:%M'); MAY=$(scutil --get ComputerName 2>/dev/null || hostname)
OK=(); LOI=()
echo "ĐỒNG BỘ DỰ ÁN VỚI GITHUB - $LUC"
for d in */; do
  d="${d%/}"; [ -d "$d/.git" ] || continue
  echo; echo "=== $d ==="
  THAYDOI=$(git -C "$d" status --porcelain)
  if [ -n "$THAYDOI" ]; then
    if echo "$THAYDOI" | grep -qiE '\.env|secret|credential|apikey|api-key'; then
      echo "  ⚠ Có file có vẻ chứa mật khẩu/API key, không tự lưu. Nhờ Claude kiểm tra dự án này."; LOI+=("$d"); continue
    fi
    git -C "$d" add -A && git -C "$d" commit -q -m "Cập nhật từ máy $MAY lúc $LUC" >/dev/null
    echo "  • Đã lưu các thay đổi trên máy này"
  fi
  if ! git -C "$d" pull --rebase -q; then
    git -C "$d" rebase --abort 2>/dev/null
    echo "  ⚠ Bị xung đột với bản trên GitHub. Nhờ Claude xử lý dự án này."; LOI+=("$d"); continue
  fi
  if ! git -C "$d" push -q; then echo "  ⚠ Không đẩy lên được GitHub."; LOI+=("$d"); continue; fi
  echo "  ✓ Đã đồng bộ"; OK+=("$d")
done
echo; echo "------------------------------"
echo "Xong: ${#OK[@]} dự án."
[ ${#LOI[@]} -gt 0 ] && echo "Cần xem lại: ${LOI[*]}"
read -r -p "Nhấn Enter để đóng..."
