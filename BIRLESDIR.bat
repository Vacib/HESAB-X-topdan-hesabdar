@echo off
cd /d "%~dp0"
if not exist hisse1.bin goto yox
if not exist hisse2.bin goto yox
if not exist hisse3.bin goto yox
if not exist hisse4.bin goto yox
if not exist hisse5.bin goto yox
if not exist hisse6.bin goto yox
copy /b hisse1.bin+hisse2.bin+hisse3.bin+hisse4.bin+hisse5.bin+hisse6.bin TopdanHesabdar-Setup-0.19.1.exe >nul
certutil -hashfile TopdanHesabdar-Setup-0.19.1.exe SHA256 | findstr /i eee45de1deeb4a05c804f6d53d3be688dea2fabbf1718675e2f5c98142516f8f >nul
if errorlevel 1 goto xeta
echo Hazirdir. Qurasdirma acilir...
start "" TopdanHesabdar-Setup-0.19.1.exe
goto son
:yox
echo Butun hisseler bu qovluqda deyil. Hamisini endirib eyni qovluga qoyun.
goto son
:xeta
del TopdanHesabdar-Setup-0.19.1.exe
echo Hisselerden biri tam enmeyib. Hamisini yeniden endirin.
:son
pause
