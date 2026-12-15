@echo off
setlocal enabledelayedexpansion

echo ============================================================
echo   Nord Lead 2 VA - Windows 10 / 11 (x64) VST3 Builder
echo ============================================================
echo.

where cmake >nul 2>&1
if errorlevel 1 (
    echo [ERROR] CMake no esta instalado o no esta en el PATH.
    echo Descargalo desde: https://cmake.org/download/
    pause
    exit /b 1
)

where git >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git no esta instalado o no esta en el PATH.
    echo Descargalo desde: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [1/4] Configurando proyecto con CMake (Visual Studio 2022 x64)...
cmake -B build -G "Visual Studio 17 2022" -A x64
if errorlevel 1 (
    echo [AVISO] Visual Studio 2022 no detectado, probando generador por defecto...
    cmake -B build -A x64
    if errorlevel 1 (
        echo [ERROR] Fallo la configuracion de CMake. Instala Visual Studio 2022 Community con "Desktop development with C++".
        pause
        exit /b 1
    )
)

echo.
echo [2/4] Compilando VST3, Standalone (.exe) y Tests en modo Release...
cmake --build build --config Release --parallel
if errorlevel 1 (
    echo [ERROR] Fallo la compilacion.
    pause
    exit /b 1
)

echo.
echo [3/4] Ejecutando pruebas unitarias DSP y SysEx...
ctest --test-dir build -C Release --output-on-failure
if errorlevel 1 (
    echo [ERROR] Fallaron las pruebas unitarias.
    pause
    exit /b 1
)

set "VST3_SRC=build\NordLead2VST3_artefacts\Release\VST3\Nord Lead 2 VA.vst3"
set "EXE_SRC=build\NordLead2VST3_artefacts\Release\Standalone\Nord Lead 2 VA.exe"
set "VST3_DST=%CommonProgramFiles%\VST3\Nord Lead 2 VA.vst3"

echo.
echo [4/4] Compilacion completada con exito!
echo   - Plugin VST3 : %VST3_SRC%
echo   - Standalone  : %EXE_SRC%
echo.

set /p INSTALL_NOW="Deseas instalar automaticamente el VST3 en %CommonProgramFiles%\VST3\ ? (S/N): "
if /I "%INSTALL_NOW%"=="S" (
    if not exist "%CommonProgramFiles%\VST3" mkdir "%CommonProgramFiles%\VST3"
    xcopy /E /I /Y "%VST3_SRC%" "%VST3_DST%" >nul
    if errorlevel 1 (
        echo [AVISO] Se requieren permisos de Administrador para copiar en %CommonProgramFiles%\VST3\.
        echo Ejecuta este script como Administrador o copia manualmente:
        echo   "%VST3_SRC%"  --^>  "%CommonProgramFiles%\VST3\"
    ) else (
        echo [OK] VST3 instalado en "%VST3_DST%"! Re-escanea plugins en tu DAW.
    )
)

echo.
pause
