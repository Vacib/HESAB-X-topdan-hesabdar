@echo off
cd /d "%~dp0"
if not exist hisse1.bin goto yox
if not exist hisse2.bin goto yox
if not exist hisse3.bin goto yox
if not exist hisse4.bin goto yox
if not exist hisse5.bin goto yox
if not exist hisse6.bin goto yox
copy /b hisse1.bin+hisse2.bin+hisse3.bin+hisse4.bin+hisse5.bin+hisse6.bin TopdanHesabdar-Setup-0.19.4.exe >nul
certutil -hashfile TopdanHesabdar-Setup-0.19.4.exe SHA256 | findstr /i 49c4e3ce3f374bfe6fa498c3c2fb723846eb4d73a74b2c4b250495d0fa06fa47 >nul
if errorlevel 1 goto xeta
echo Hazirdir. Qurasdirma acilir...
start "" TopdanHesabdar-Setup-0.19.4.exe
goto son
:yox
echo Butun hisseler bu qovluqda deyil. Hamisini endirib eyni qovluga qoyun.
goto son
:xeta
del TopdanHesabdar-Setup-0.19.4.exe
echo Hisselerden biri tam enmeyib. Hamisini yeniden endirin.
:son
pause
