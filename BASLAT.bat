@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "" cmd /c "timeout /t 2 >nul & start http://127.0.0.1:8000/oyun_dunyam.html"
  py -m http.server 8000
  goto end
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "" cmd /c "timeout /t 2 >nul & start http://127.0.0.1:8000/oyun_dunyam.html"
  python -m http.server 8000
  goto end
)
echo Python bulunamadi. Flash oyunlarini yerel dosyada calistirmak icin Python 3 gerekiyor.
echo Alternatif olarak dosyayi bir web sunucusunda yayinlayabilirsin.
pause
:end
