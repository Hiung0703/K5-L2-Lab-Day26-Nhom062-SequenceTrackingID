[CmdletBinding()]
param(
    [string]$Server = "http://localhost:8080",
    [string]$Backup = "cvat/d26_nhom_backup.zip"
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
    $python = Get-Command python -ErrorAction SilentlyContinue
    if ($python) {
        $globalCli = Join-Path (Split-Path $python.Source -Parent) "Scripts\cvat-cli.exe"
        if (Test-Path -LiteralPath $globalCli) {
            $cli = Get-Item -LiteralPath $globalCli
        }
    }
}
if (-not $cli) {
    $localCli = Join-Path $PSScriptRoot "..\.venv\Scripts\cvat-cli.exe"
    if (Test-Path -LiteralPath $localCli) {
        $cli = Get-Item -LiteralPath $localCli
    }
}
if (-not $cli) {
    throw "cvat-cli was not found. Install it with: python -m pip install cvat-cli"
}

$backupPath = (Resolve-Path -LiteralPath $Backup -ErrorAction Stop).Path
$about = Get-CvatAbout
Write-Host "CVAT: $($about.version) - $($about.name)"
Write-Host "Creating task from backup: $backupPath"
Write-Host "CVAT CLI will ask for username/password unless CVAT_ACCESS_TOKEN is configured."

# Do not pass or store passwords/tokens in the repository.
& $cli.Source --server-host $Server task create-from-backup $backupPath

if ($LASTEXITCODE -ne 0) {
    throw "CVAT CLI failed with exit code $LASTEXITCODE. Check the Requests page in CVAT."
}

Write-Host "Task creation request sent. Open CVAT -> Requests, wait for Finished, then rename the task to P1."
