@echo off
echo Starting NoteAndMore Project...
echo.

REM Check if node_modules exist, if not, install dependencies
if not exist "BackEnd\node_modules" (
    echo Installing BackEnd dependencies...
    cd BackEnd
    call npm install
    cd ..
)

if not exist "FrontEnd\node_modules" (
    echo Installing FrontEnd dependencies...
    cd FrontEnd
    call npm install
    cd ..
)

echo.
echo Starting BackEnd server...
start "BackEnd Server" cmd /k "cd BackEnd && npm run dev"

REM Wait a moment for backend to start
timeout /t 2 /nobreak >nul

echo Starting FrontEnd server...
start "FrontEnd Server" cmd /k "cd FrontEnd && npm run dev"

echo.
echo Both servers are starting in separate windows.
echo BackEnd: http://localhost:5000
echo FrontEnd: http://localhost:5173
echo.
echo Press any key to exit this window (servers will continue running)...
pause >nul
