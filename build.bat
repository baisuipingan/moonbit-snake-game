@echo off
echo Building MoonBit Snake Game...
echo.

:: 检查 MoonBit 编译器是否可用
moon --version >nul 2>&1
if errorlevel 1 (
    echo Error: MoonBit compiler not found!
    echo Please install MoonBit compiler and add it to PATH.
    pause
    exit /b 1
)

:: 清理之前的构建文件
echo Cleaning previous build...
if exist "target" rmdir /s /q "target"
if exist "*.js" del "*.js"
if exist "*.wasm" del "*.wasm"

:: 编译 MoonBit 项目
echo Compiling MoonBit source code...
moon build --target js

if errorlevel 1 (
    echo.
    echo Build failed! Please check the error messages above.
    pause
    exit /b 1
)

echo.
echo Build completed successfully!
echo.
echo Generated files:
dir /b *.js 2>nul
dir /b *.wasm 2>nul

echo.
echo To run the game:
echo 1. Start a local HTTP server in this directory
echo 2. Open index.html in your browser
echo.
echo Example commands:
echo   python -m http.server 8000
echo   npx serve .
echo   php -S localhost:8000
echo.
pause