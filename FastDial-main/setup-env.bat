@echo off
REM Setup script to configure environment variables for all FastDial services
REM This script creates .env.local files in frontend directories

setlocal enabledelayedexpansion
set PROJECT_ROOT=%~dp0

echo.
echo ========================================
echo  FastDial Environment Setup
echo ========================================
echo.
echo Setting up environment configuration...
echo.

REM Create .env.local for admin_frontend
echo Creating .env.local for admin_frontend...
(
  echo # This file is auto-generated. Edit the root .env file instead.
  echo VITE_API_URL=http://localhost:5000/api/v1
  echo VITE_SOCKET_URL=http://localhost:5000
) > "%PROJECT_ROOT%admin_frontend\.env.local"

REM Create .env.local for user_vendor_frontend
echo Creating .env.local for user_vendor_frontend...
(
  echo # This file is auto-generated. Edit the root .env file instead.
  echo VITE_API_URL=http://localhost:5000/api/v1
  echo VITE_SOCKET_URL=http://localhost:5000
) > "%PROJECT_ROOT%user_vendor_frontend\.env.local"

echo.
echo ========================================
echo  Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Edit .env file in the root directory with your actual values
echo 2. Database: Update DB_USER, DB_PASSWORD, DB_NAME
echo 3. API Keys: Add Razorpay and AWS S3 credentials
echo 4. JWT Secret: Change JWT_SECRET to a secure value
echo 5. Run START_PROJECT.bat to start all services
echo.
echo Environment files created:
echo - Root: .env
echo - Admin Frontend: admin_frontend\.env.local
echo - Vendor Frontend: user_vendor_frontend\.env.local
echo.
pause
