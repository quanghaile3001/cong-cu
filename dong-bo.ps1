# Đồng bộ TẤT CẢ dự án trong thư mục này với GitHub (lưu thay đổi -> kéo bản mới -> đẩy lên)
# Chạy: bấm đúp file "dong-bo.bat". Chỉ xem tình trạng, không thay đổi gì: dong-bo.bat -ChiXem
param([switch]$ChiXem)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$goc = Split-Path $PSScriptRoot -Parent   # thư mục chứa tất cả dự án (ngay trên thư mục Cong cu)
$luc = Get-Date -Format 'dd/MM/yyyy HH:mm'
$may = $env:COMPUTERNAME
$ok = @(); $loi = @()

Write-Host "ĐỒNG BỘ DỰ ÁN VỚI GITHUB - $luc" -ForegroundColor Yellow
$duAn = Get-ChildItem $goc -Directory | Where-Object { Test-Path (Join-Path $_.FullName '.git') }

foreach ($d in $duAn) {
  $ten = $d.Name; $p = $d.FullName
  Write-Host "`n=== $ten ===" -ForegroundColor Cyan

  if ($ChiXem) {
    git -C $p fetch -q
    git -C $p status -sb | Select-Object -First 8
    continue
  }

  # 1. Lưu thay đổi trên máy này (bỏ qua nếu thấy file bí mật như .env)
  $thayDoi = git -C $p status --porcelain
  if ($thayDoi) {
    if ($thayDoi -match '\.env|secret|credential|apikey|api-key') {
      Write-Host "  ⚠ Có file có vẻ chứa mật khẩu/API key, không tự lưu. Nhờ Claude kiểm tra dự án này." -ForegroundColor Red
      $loi += $ten; continue
    }
    git -C $p add -A
    git -C $p commit -q -m "Cập nhật từ máy $may lúc $luc" | Out-Null
    Write-Host "  • Đã lưu các thay đổi trên máy này"
  }

  # 2. Kéo bản mới từ GitHub
  git -C $p pull --rebase -q
  if ($LASTEXITCODE -ne 0) {
    git -C $p rebase --abort 2>$null
    Write-Host "  ⚠ Bị xung đột với bản trên GitHub (cùng sửa một chỗ ở 2 máy). Nhờ Claude xử lý dự án này." -ForegroundColor Red
    $loi += $ten; continue
  }

  # 3. Đẩy lên GitHub
  git -C $p push -q
  if ($LASTEXITCODE -ne 0) {
    Write-Host "  ⚠ Không đẩy lên được GitHub (kiểm tra mạng / đăng nhập)." -ForegroundColor Red
    $loi += $ten; continue
  }
  Write-Host "  ✓ Đã đồng bộ" -ForegroundColor Green
  $ok += $ten
}

if (-not $ChiXem) {
  Write-Host "`n------------------------------"
  Write-Host ("Xong: {0} dự án." -f $ok.Count) -ForegroundColor Green
  if ($loi.Count) { Write-Host ("Cần xem lại: " + ($loi -join ', ')) -ForegroundColor Red }
}
