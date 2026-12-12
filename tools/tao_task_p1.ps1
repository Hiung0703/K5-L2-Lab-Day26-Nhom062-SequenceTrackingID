[CmdletBinding()]
param(
    [string]$Server = "http://localhost:8080",
    [string]$Backup = "cvat/d26_nhom_backup.zip",
    [switch]$AllowOtherVersion
)

$ErrorActionPreference = "Stop"

function Get-CvatAbout {
    $response = Invoke-WebRequest -Uri "$Server/api/server/about" -UseBasicParsing
    $content = if ($response.Content -is [byte[]]) {
        [Text.Encoding]::UTF8.GetString($response.Content)
    } else {
        [string]$response.Content
    }
    return ($content | ConvertFrom-Json)
}

if (-not (Get-Command cvat-cli -ErrorAction SilentlyContinue)) {
    throw "Chưa tìm thấy cvat-cli. Cài một lần bằng: python -m pip install cvat-cli"
}

$backupPath = (Resolve-Path -LiteralPath $Backup -ErrorAction Stop).Path
$about = Get-CvatAbout
Write-Host "CVAT: $($about.version) - $($about.name)"

if ($about.version -ne "2.81.0" -and -not $AllowOtherVersion) {
    throw "Bài yêu cầu CVAT 2.81.0 nhưng server đang là $($about.version). Hãy chuyển Docker về v2.81.0 rồi chạy lại. Nếu Coach cho phép phiên bản khác, thêm -AllowOtherVersion."
}

Write-Host "Tạo task từ backup: $backupPath"
Write-Host "CVAT CLI sẽ hỏi username/password nếu bạn chưa cấu hình CVAT_ACCESS_TOKEN."

# Không truyền mật khẩu/token trên command line và không ghi credential vào repo.
& cvat-cli --server-host $Server task create-from-backup $backupPath

if ($LASTEXITCODE -ne 0) {
    throw "CVAT CLI tạo task thất bại, mã lỗi $LASTEXITCODE. Kiểm tra trang Requests trong CVAT."
}

Write-Host "Đã gửi yêu cầu tạo task. Mở CVAT -> Requests, chờ Finished, rồi đổi tên task thành P1."
