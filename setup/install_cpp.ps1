# Installs the GCC C++ compiler (MSYS2 UCRT64) and the VS Code C/C++ extension.
$ErrorActionPreference = 'Stop'
Write-Host "=== Step 1/4: Installing MSYS2 (this can take a few minutes) ===" -ForegroundColor Cyan
if (-not (Test-Path 'C:\msys64\usr\bin\bash.exe')) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $ProgressPreference = 'SilentlyContinue'
    $exe = Join-Path $env:TEMP 'msys2-installer.exe'
    Write-Host "Downloading MSYS2 installer (~100 MB)..."
    try {
        Invoke-WebRequest -UseBasicParsing 'https://repo.msys2.org/distrib/msys2-x86_64-latest.exe' -OutFile $exe
    } catch {
        Invoke-WebRequest -UseBasicParsing 'https://github.com/msys2/msys2-installer/releases/download/nightly-x86_64/msys2-x86_64-latest.exe' -OutFile $exe
    }
    Write-Host "Installing MSYS2 to C:\msys64 ..."
    Start-Process -FilePath $exe -ArgumentList 'in','--confirm-command','--accept-messages','--root','C:/msys64' -Wait
}
if (-not (Test-Path 'C:\msys64\usr\bin\bash.exe')) {
    Write-Host "MSYS2 did not install to C:\msys64. Install it from https://www.msys2.org then run this again." -ForegroundColor Red
    Read-Host "Press Enter to close"; exit 1
}

Write-Host "=== Step 2/4: Installing g++ and gdb ===" -ForegroundColor Cyan
& 'C:\msys64\usr\bin\bash.exe' -lc "pacman -Syu --noconfirm"
& 'C:\msys64\usr\bin\bash.exe' -lc "pacman -S --noconfirm --needed mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-gdb"

Write-Host "=== Step 3/4: Adding compiler to PATH ===" -ForegroundColor Cyan
$bin = 'C:\msys64\ucrt64\bin'
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $bin) {
    [Environment]::SetEnvironmentVariable('Path', ($userPath.TrimEnd(';') + ";$bin"), 'User')
}
$env:Path += ";$bin"

Write-Host "=== Step 4/4: Installing VS Code C/C++ extension ===" -ForegroundColor Cyan
if (Get-Command code -ErrorAction SilentlyContinue) {
    code --install-extension ms-vscode.cpptools --force
} else {
    Write-Host "'code' command not found - in VS Code, install the 'C/C++' extension by Microsoft manually." -ForegroundColor Yellow
}

Write-Host ""
& "$bin\g++.exe" --version
Write-Host "DONE! Close ALL VS Code windows and reopen VS Code." -ForegroundColor Green
Read-Host "Press Enter to close"
