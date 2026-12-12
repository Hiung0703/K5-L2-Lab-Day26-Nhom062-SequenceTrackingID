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

$cli = Get-Command cvat-cli -ErrorAction SilentlyContinue
if (-not $cli) {
    $localCli = Join-Path $PSScriptRoot "..\.venv\Scripts\cvat-cli.exe"
    if (Test-Path -LiteralPath $localCli) {
        $cli = Get-Item -LiteralPath $localCli
    } else {
        throw "Chưa tìm thấy cvat-cli. Cài một lần bằng: python -m pip install cvat-cli"
    }
}

$backupPath = (Resolve-Path -LiteralPath $Backup -ErrorAction Stop).Path
$about = Get-CvatAbout
Write-Host "CVAT: $($about.version) - $($about.name)"

Write-Host "Tạo task từ backup: $backupPath"
Write-Host "CVAT CLI sẽ hỏi username/password nếu bạn chưa cấu hình CVAT_ACCESS_TOKEN."

# Không truyền mật khẩu/token trên command line và không ghi credential vào repo.
& $cli.Source --server-host $Server task create-from-backup $backupPath

if ($LASTEXITCODE -ne 0) {
    throw "CVAT CLI tạo task thất bại, mã lỗi $LASTEXITCODE. Kiểm tra trang Requests trong CVAT."
}

Write-Host "Đã gửi yêu cầu tạo task. Mở CVAT -> Requests, chờ Finished, rồi đổi tên task thành P1."
