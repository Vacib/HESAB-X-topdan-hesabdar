@echo off
cd /d "%~dp0"
if not exist hisse1.bin goto yox
if not exist hisse2.bin goto yox
if not exist hisse3.bin goto yox
if not exist hisse4.bin goto yox
if not exist hisse5.bin goto yox
if not exist hisse6.bin goto yox
copy /b hisse1.bin+hisse2.bin+hisse3.bin+hisse4.bin+hisse5.bin+hisse6.bin TopdanHesabdar-Setup-0.17.0.exe >nul
certutil -hashfile TopdanHesabdar-Setup-0.17.0.exe SHA256 | findstr /i 64213273ca454e93e81ef65ff068cd0721450d25142fc70bf351e50a7aad8ff8 >nul
if errorlevel 1 goto xeta
echo Hazirdir. Qurasdirma acilir...
start "" TopdanHesabdar-Setup-0.17.0.exe
goto son
:yox
echo Butun hisseler bu qovluqda deyil. Hamisini endirib eyni qovluga qoyun.
goto son
:xeta
del TopdanHesabdar-Setup-0.17.0.exe
echo Hisselerden biri tam enmeyib. Hamisini yeniden endirin.
:son
pause
