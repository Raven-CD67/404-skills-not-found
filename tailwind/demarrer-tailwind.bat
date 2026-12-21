@echo off
title Klivio - Tailwind
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
    echo Node.js n'est pas encore installe : installation de Node.js LTS avec winget...
    echo Si Windows demande une autorisation, clique sur OUI.
    echo.
    winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
    echo.
    echo ============================================================
    echo  Node.js est installe.
    echo  Ferme cette fenetre, puis double-clique encore une fois
    echo  sur demarrer-tailwind.bat pour lancer Tailwind.
    echo ============================================================
    pause
    exit /b
)

echo Node.js trouve :
node -v
echo.

if not exist node_modules (
    echo Installation de Tailwind - premiere fois seulement...
    call npm install
    echo.
)

echo Tailwind tourne. Laisse cette fenetre ouverte pendant que tu codes.
echo Pour arreter : ferme la fenetre.
echo.
call npm run dev
pause
