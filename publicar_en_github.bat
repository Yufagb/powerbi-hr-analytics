@echo off
setlocal
cd /d "%~dp0"

where git >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Git no esta instalado o no esta en el PATH.
    pause
    exit /b 1
)

echo ============================================
echo  Publicar "Banco Aurum RH" en GitHub
echo ============================================
echo.
echo PASO 1: Se abrira github.com/new en tu navegador.
echo         Crea el repositorio: publico, SIN README ni .gitignore.
echo         Nombre sugerido: powerbi-hr-analytics
echo.
start https://github.com/new
echo Cuando el repo este creado, vuelve aqui y...
pause

set /p GHUSER=Tu usuario de GitHub:
set /p REPO=Nombre del repo (Enter = powerbi-hr-analytics):
if "%REPO%"=="" set REPO=powerbi-hr-analytics

echo.
echo PASO 2: Subiendo archivos...
git init
git add .
git commit -m "Banco Aurum - HR Analytics Dashboard (Power BI PBIP)"
git branch -M main
git remote remove origin >nul 2>nul
git remote add origin https://github.com/%GHUSER%/%REPO%.git
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERROR] El push fallo. Revisa que el repo exista y que te hayas autenticado.
) else (
    echo.
    echo LISTO: https://github.com/%GHUSER%/%REPO%
    start https://github.com/%GHUSER%/%REPO%
)
pause
