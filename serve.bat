@echo off
echo Starting development server for MoonBit Snake Game...
echo.

:: 检查是否有可用的HTTP服务器
set SERVER_FOUND=0

:: 检查 Python
python --version >nul 2>&1
if not errorlevel 1 (
    echo Using Python HTTP server...
    echo Game will be available at: http://localhost:8000
    echo Press Ctrl+C to stop the server
    echo.
    python -m http.server 8000
    set SERVER_FOUND=1
    goto :end
)

:: 检查 Node.js 和 npx
npx --version >nul 2>&1
if not errorlevel 1 (
    echo Using Node.js serve...
    echo Installing serve if not already installed...
    npx serve . -p 8000
    set SERVER_FOUND=1
    goto :end
)

:: 检查 PHP
php --version >nul 2>&1
if not errorlevel 1 (
    echo Using PHP built-in server...
    echo Game will be available at: http://localhost:8000
    echo Press Ctrl+C to stop the server
    echo.
    php -S localhost:8000
    set SERVER_FOUND=1
    goto :end
)

:: 如果没有找到任何服务器
if %SERVER_FOUND%==0 (
    echo Error: No HTTP server found!
    echo.
    echo Please install one of the following:
    echo   - Python 3: https://python.org
    echo   - Node.js: https://nodejs.org
    echo   - PHP: https://php.net
    echo.
    echo Or manually start a HTTP server in this directory.
    pause
    exit /b 1
)

:end
echo.
echo Server stopped.
pause