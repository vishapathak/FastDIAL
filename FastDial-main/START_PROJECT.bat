@echo off
REM FastDial Project Startup Script
REM This script starts the entire FastDial project with dynamic port allocation

setlocal enabledelayedexpansion
set PROJECT_ROOT=%~dp0

echo.
echo ========================================
echo   FastDial Project Startup
echo ========================================
echo.
echo [0/5] Finding available ports...

REM Create a PowerShell script to find available ports
set PSFILE=%TEMP%\find_ports.ps1
(
  echo [System.Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties^(^).GetActiveTcpListeners^(^) ^| ForEach-Object { $_.Port } > $env:TEMP\used_ports.txt
  echo $used_ports = Get-Content $env:TEMP\used_ports.txt
  echo $port = 5000
  echo while ($used_ports -contains $port^) { $port++ }
  echo $port
) > %PSFILE%

REM Find backend port
for /f %%i in ('powershell -NoProfile -ExecutionPolicy Bypass -Command "[System.Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners() | ForEach-Object { [int]$_.Port }" 2^>nul ^| findstr /R "^[0-9]*$" ^| sort /n ^| tail -1') do set /a BACKEND_PORT=5000

REM Check if backend port is in use and find next available
:CheckBackendPort
netstat -ano 2>nul | find ":%BACKEND_PORT% " >nul
if %ERRORLEVEL% EQU 0 (
  set /a BACKEND_PORT=%BACKEND_PORT%+1
  if %BACKEND_PORT% GTR 65535 set BACKEND_PORT=3000
  goto CheckBackendPort
)

REM Find admin port
set ADMIN_PORT=5173
:CheckAdminPort
netstat -ano 2>nul | find ":%ADMIN_PORT% " >nul
if %ERRORLEVEL% EQU 0 (
  set /a ADMIN_PORT=%ADMIN_PORT%+1
  if %ADMIN_PORT% GTR 65535 set ADMIN_PORT=5000
  goto CheckAdminPort
)

REM Find vendor port
set VENDOR_PORT=5174
:CheckVendorPort
netstat -ano 2>nul | find ":%VENDOR_PORT% " >nul
if %ERRORLEVEL% EQU 0 (
  set /a VENDOR_PORT=%VENDOR_PORT%+1
  if %VENDOR_PORT% GTR 65535 set VENDOR_PORT=5001
  goto CheckVendorPort
)

echo Found available ports:
echo   Backend:        %BACKEND_PORT%
echo   Admin Frontend:  %ADMIN_PORT%
echo   Vendor Frontend: %VENDOR_PORT%
echo.

REM Create batch files for each service to ensure variables are properly set
set BACKEND_STARTER=%TEMP%\start_backend.bat
set ADMIN_STARTER=%TEMP%\start_admin.bat
set VENDOR_STARTER=%TEMP%\start_vendor.bat

(
  echo @echo off
  echo cd /d "%PROJECT_ROOT%backend"
  echo set PORT=%BACKEND_PORT%
  echo npm run dev
) > %BACKEND_STARTER%

(
  echo @echo off
  echo cd /d "%PROJECT_ROOT%admin_frontend"
  echo set ADMIN_PORT=%ADMIN_PORT%
  echo npm run dev
) > %ADMIN_STARTER%

(
  echo @echo off
  echo cd /d "%PROJECT_ROOT%user_vendor_frontend"
  echo set VENDOR_PORT=%VENDOR_PORT%
  echo npm run dev
) > %VENDOR_STARTER%

REM Start MySQL
echo [1/4] Starting MySQL Server...
start "MySQL Server" cmd /k call "%PROJECT_ROOT%start_mysql.bat"
timeout /t 3 /nobreak

REM Start Backend Server
echo [2/4] Starting Backend Server on port %BACKEND_PORT%...
start "Backend Server - Port %BACKEND_PORT%" cmd /k %BACKEND_STARTER%
timeout /t 2 /nobreak

REM Start Admin Frontend
echo [3/4] Starting Admin Frontend on port %ADMIN_PORT%...
start "Admin Frontend - Port %ADMIN_PORT%" cmd /k %ADMIN_STARTER%
timeout /t 2 /nobreak

REM Start User/Vendor Frontend
echo [4/4] Starting User/Vendor Frontend on port %VENDOR_PORT%...
start "Vendor Frontend - Port %VENDOR_PORT%" cmd /k %VENDOR_STARTER%

echo.
echo ========================================
echo   All Services Starting...
echo ========================================
echo.
echo Backend:        http://localhost:%BACKEND_PORT%
echo Admin Frontend:  http://localhost:%ADMIN_PORT%
echo Vendor Frontend: http://localhost:%VENDOR_PORT%
echo.
echo All services will open in separate windows above.
echo Close any window to stop that service.
echo.
pause
