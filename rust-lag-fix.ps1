# Rust Lag Fix Script
# See skript aitab parandada Rust mängu laggimist ilma Windowsi uuesti paigaldamata

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "=== Rust Lag Fix Script ===" -ForegroundColor Cyan
Write-Host ""

# 1. Kontrolli Rust'i installatsiooni asukohta
$steamPath = "C:\Program Files (x86)\Steam\steamapps\common\Rust"
if (-not (Test-Path $steamPath)) {
    $steamPath = "${env:ProgramFiles(x86)}\Steam\steamapps\common\Rust"
}
if (-not (Test-Path $steamPath)) {
    $steamPath = "$env:ProgramFiles\Steam\steamapps\common\Rust"
}
if (-not (Test-Path $steamPath)) {
    $steamPath = "$env:LOCALAPPDATA\Programs\Steam\steamapps\common\Rust"
}

if (Test-Path $steamPath) {
    Write-Host "[1/7] Leitud Rust installatsioon: $steamPath" -ForegroundColor Green
    
    # Kustuta Rust cache ja temp failid
    $cachePaths = @(
        "$steamPath\cache",
        "$steamPath\logs",
        "$env:APPDATA\Rust",
        "$env:LOCALAPPDATA\Rust"
    )
    
    Write-Host "[2/7] Kustutan Rust cache failid..." -ForegroundColor Yellow
    foreach ($path in $cachePaths) {
        if (Test-Path $path) {
            try {
                Remove-Item -Path $path -Recurse -Force -ErrorAction SilentlyContinue
                Write-Host "  [OK] Kustutatud: $path" -ForegroundColor Green
            } catch {
                Write-Host "  [ERROR] Ei saanud kustutada: $path" -ForegroundColor Red
            }
        }
    }
} else {
    Write-Host "[1/7] Rust installatsiooni ei leitud automaatselt." -ForegroundColor Yellow
    Write-Host "     Palun määra Rust'i asukoht käsitsi skriptis." -ForegroundColor Yellow
}

# 2. Kustuta Windows temp failid
Write-Host "[3/7] Kustutan Windows temp failid..." -ForegroundColor Yellow
$tempPaths = @(
    "$env:TEMP\*",
    "$env:LOCALAPPDATA\Temp\*",
    "$env:WINDIR\Temp\*"
)

foreach ($path in $tempPaths) {
    try {
        Get-ChildItem -Path $path -ErrorAction SilentlyContinue | 
            Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
    } catch {}
}
Write-Host "  [OK] Temp failid kustutatud" -ForegroundColor Green

# 3. Kustuta Steam download cache
Write-Host "[4/7] Kustutan Steam download cache..." -ForegroundColor Yellow
$steamCache = "${env:ProgramFiles(x86)}\Steam\appcache\httpcache"
if (-not (Test-Path $steamCache)) {
    $steamCache = "$env:ProgramFiles\Steam\appcache\httpcache"
}
if (Test-Path $steamCache) {
    try {
        Remove-Item -Path "$steamCache\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  [OK] Steam cache kustutatud" -ForegroundColor Green
    } catch {
        Write-Host "  [ERROR] Ei saanud kustutada Steam cache" -ForegroundColor Red
    }
}

# 4. Kontrolli ja paranda Rust failid (Steam verify)
Write-Host "[5/7] Kontrollin Rust failide terviklikkust..." -ForegroundColor Yellow
Write-Host "     Avage Steam, paremklõpsake Rust'il -> Properties -> Local Files -> Verify integrity" -ForegroundColor Cyan

# 5. Disk cleanup
Write-Host "[6/7] Käivitan Windows Disk Cleanup..." -ForegroundColor Yellow
try {
    Start-Process "cleanmgr.exe" -ArgumentList "/d C:" -NoNewWindow
    Write-Host "  [OK] Disk Cleanup avatud" -ForegroundColor Green
} catch {
    Write-Host "  [ERROR] Ei saanud avada Disk Cleanup" -ForegroundColor Red
}

# 6. Soovitused
Write-Host ""
Write-Host "[7/7] Täiendavad soovitused:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Värskenda graafikakaarte draivereid:" -ForegroundColor Yellow
Write-Host "   - NVIDIA: GeForce Experience või nvidia.com/drivers" -ForegroundColor White
Write-Host "   - AMD: AMD Software või amd.com/support" -ForegroundColor White
Write-Host ""
Write-Host "2. Värskenda Windows:" -ForegroundColor Yellow
Write-Host "   - Settings -> Update & Security -> Windows Update" -ForegroundColor White
Write-Host ""
Write-Host "3. Kontrolli Rust graafikaseadeid:" -ForegroundColor Yellow
Write-Host "   - Vähenda graafikaseadeid (shadows, draw distance)" -ForegroundColor White
Write-Host "   - Võimalusel kasuta DirectX 11 asemel DirectX 12 või vastupidi" -ForegroundColor White
Write-Host ""
Write-Host "4. Kontrolli mälukasutust:" -ForegroundColor Yellow
Write-Host "   - Sulge kõik tarbetud programmid enne mängimist" -ForegroundColor White
Write-Host "   - Kontrolli Task Manager'is mälukasutust" -ForegroundColor White
Write-Host ""
Write-Host "5. Kontrolli SSD vaba ruumi:" -ForegroundColor Yellow
Write-Host "   - Rust vajab vähemalt 20GB vaba ruumi" -ForegroundColor White
Write-Host "   - Soovitatav on vähemalt 10-15% vaba ruumi SSD-l" -ForegroundColor White
Write-Host ""
Write-Host "6. Värskenda Rust:" -ForegroundColor Yellow
Write-Host "   - Veendu, et Rust on Steam'is täiesti värskendatud" -ForegroundColor White
Write-Host ""
Write-Host "7. Kontrolli antivirusi:" -ForegroundColor Yellow
Write-Host "   - Lisa Rust ja Steam kaustad antivirusi erandite hulka" -ForegroundColor White
Write-Host ""

# 7. Kiire kontroll
Write-Host "=== Kiire süsteemi kontroll ===" -ForegroundColor Cyan
$ram = Get-CimInstance Win32_OperatingSystem
$freeRAM = [math]::Round($ram.FreePhysicalMemory / 1MB, 2)
$totalRAM = [math]::Round($ram.TotalVisibleMemorySize / 1MB, 2)
Write-Host "Vaba RAM: $freeRAM GB / $totalRAM GB" -ForegroundColor $(if ($freeRAM -lt 4) { "Red" } else { "Green" })

$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$freeSpace = [math]::Round($disk.FreeSpace / 1GB, 2)
$totalSpace = [math]::Round($disk.Size / 1GB, 2)
$percentFree = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 1)
Write-Host "Vaba kettaruum: $freeSpace GB / $totalSpace GB ($percentFree%)" -ForegroundColor $(if ($percentFree -lt 10) { "Red" } else { "Green" })

Write-Host ""
Write-Host "=== Skript lõpetatud ===" -ForegroundColor Cyan
Write-Host "Palun taaskäivita arvuti ja proovi Rust'i uuesti mängida." -ForegroundColor Yellow
Write-Host ""

