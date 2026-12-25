@echo off
cd /d "%~dp0"
if not exist hisse1.bin goto yox
if not exist hisse2.bin goto yox
if not exist hisse3.bin goto yox
if not exist hisse4.bin goto yox
if not exist hisse5.bin goto yox
if not exist hisse6.bin goto yox
copy /b hisse1.bin+hisse2.bin+hisse3.bin+hisse4.bin+hisse5.bin+hisse6.bin TopdanHesabdar-Setup-0.18.0.exe >nul
certutil -hashfile TopdanHesabdar-Setup-0.18.0.exe SHA256 | findstr /i 13c32f16316445764381f9070027aef34150c7a60b209585f1ae64843786c615 >nul
if errorlevel 1 goto xeta
echo Hazirdir. Qurasdirma acilir...
start "" TopdanHesabdar-Setup-0.18.0.exe
goto son
:yox
echo Butun hisseler bu qovluqda deyil. Hamisini endirib eyni qovluga qoyun.
goto son
:xeta
del TopdanHesabdar-Setup-0.18.0.exe
echo Hisselerden biri tam enmeyib. Hamisini yeniden endirin.
:son
pause
