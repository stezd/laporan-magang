@echo off
setlocal enabledelayedexpansion
REM =============================================================================
REM make.bat -- Windows build wrapper untuk Template Laporan Magang SSMI IPB
REM
REM Pemakaian:
REM   make.bat              Bangun PDF (LuaLaTeX + Biber)
REM   make.bat build        Bangun PDF
REM   make.bat clean        Hapus file sementara dan build/
REM   make.bat distclean    Hapus build/, dist/, dan main.pdf
REM   make.bat validate     Validasi sintaks LaTeX dengan chktex
REM   make.bat help         Tampilkan bantuan
REM =============================================================================

set "TARGET=%~1"
if "%TARGET%"=="" set "TARGET=build"

set "PATH=%PATH%;C:\texlive\2026\bin\windows;C:\Program Files\MiKTeX\miktex\bin\x64;C:\Users\%USERNAME%\AppData\Local\Programs\MiKTeX\miktex\bin\x64"
set "TEXINPUTS=.;config\;build\;"
set "BIBINPUTS=.;refs\;"

REM Ekstrak metadata bersih dari config\information.tex via PowerShell
for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "$c = Get-Content -Raw 'config\information.tex'; function GetVal($k,$f){ if($c -match ('\\newcommand\{\\'+$k+'\}\{([^}]*)\}')){ $v=$Matches[1].Trim(); if($v -and $v -notmatch '[\[\]]'){ return ($v -replace '[^A-Za-z0-9_-]+','_').Trim('_') } } return $f }; $p=GetVal 'ProgramStudiSingkat' 'SSMI'; $n=GetVal 'NamaMahasiswa' 'Mahasiswa'; $t=GetVal 'Tahun' (Get-Date -Format 'yyyy'); Write-Output ('Laporan_Magang_' + $p + '_' + $n + '_' + $t)"`) do set "OUT_NAME=%%i"

if "%OUT_NAME%"=="" set "OUT_NAME=Laporan_Magang_SSMI_IPB"
set "OUT_PATH=dist\%OUT_NAME%.pdf"

if /I "%TARGET%"=="build" goto :build
if /I "%TARGET%"=="all" goto :build
if /I "%TARGET%"=="lualatex" goto :build
if /I "%TARGET%"=="clean" goto :clean
if /I "%TARGET%"=="distclean" goto :distclean
if /I "%TARGET%"=="validate" goto :validate
if /I "%TARGET%"=="help" goto :help
if /I "%TARGET%"=="-h" goto :help
if /I "%TARGET%"=="--help" goto :help
goto :help

:build
where latexmk >nul 2>nul
if errorlevel 1 (
    echo [FAIL] latexmk tidak ditemukan. Pastikan TeX Live atau MiKTeX terpasang di PATH.
    exit /b 1
)
if not exist build mkdir build
if not exist dist mkdir dist

echo :: Building %OUT_NAME%.pdf via latexmk (LuaLaTeX + Biber)
latexmk -lualatex -file-line-error -halt-on-error -interaction=nonstopmode -output-directory=build -aux-directory=build -jobname=tmp main.tex
if errorlevel 1 (
    echo [FAIL] Kompilasi gagal. Periksa build\tmp.log untuk detail.
    exit /b 1
)
if exist build\tmp.pdf (
    copy /Y build\tmp.pdf "%OUT_PATH%" >nul
    copy /Y build\tmp.pdf "main.pdf" >nul
    echo [OK] %OUT_PATH%
    echo [OK] main.pdf
) else (
    echo [FAIL] Berkas PDF tidak dihasilkan.
    exit /b 1
)
goto :eof

:clean
echo :: Cleaning build artifacts...
if exist build rmdir /S /Q build
del /Q *.aux *.log *.toc *.lof *.lot *.loa *.fls *.out *.bbl *.blg *.bcf *.run.xml *.fdb_latexmk *.synctex.gz 2>nul
echo [OK] Cleaned
goto :eof

:distclean
call :clean
if exist dist rmdir /S /Q dist
if exist main.pdf del /Q main.pdf
echo [OK] Distclean complete
goto :eof

:validate
where chktex >nul 2>nul
if errorlevel 1 (
    echo [FAIL] chktex tidak ditemukan di PATH.
    exit /b 1
)
echo :: Validating LaTeX source with chktex...
chktex -q -l .chktexrc -I main.tex
if errorlevel 1 (
    echo [FAIL] Validasi menemukan peringatan/kesalahan.
    exit /b 1
)
echo [OK] Validation complete
goto :eof

:help
echo.
echo   Template Laporan Magang SSMI IPB
echo   ================================
echo.
echo   make.bat              Bangun PDF (LuaLaTeX + Biber)
echo   make.bat build        Bangun PDF
echo   make.bat clean        Hapus file sementara dan build\
echo   make.bat distclean    Hapus build\, dist\, dan main.pdf
echo   make.bat validate     Validasi sintaks dengan chktex
echo   make.bat help         Tampilkan pesan bantuan ini
echo.
echo   Target PDF: %OUT_PATH%
echo.
goto :eof
