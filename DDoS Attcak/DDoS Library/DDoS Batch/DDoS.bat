@echo off
title DDoS Attack 
chcp 65001 >nul


color 1F
cls


echo #######   #######   #######   ####### 
echo #     #   #     #   #     #   #       
echo #     #   #     #   #     #   ####### 
echo #     #   #     #   #     #         # 
echo #######   #######   #######   ####### 
echo.


powershell -Command "Write-Host 'Enter the IP address you will use to launch a DDoS attack.' -ForegroundColor DarkMagenta"

echo.
set /p ip=">>> "
echo.

echo %ip% adresine test paketleri gönderiliyor...
echo.


ping -n 4 %ip% > ping_result.txt


type ping_result.txt

echo.
echo ------------------------------------------------
powershell -Command "Write-Host '--- PAKET ANALİZİ ---' -ForegroundColor DarkMagenta"

:: Gönderilen/Alınan paket durumunu ve başarı oranını filtreleyip gösterir
findstr /C:"Paket" /C:"Packets" ping_result.txt
findstr /C:"Kayma" /C:"Approximate" ping_result.txt

:: Geçici dosyayı temizle
del ping_result.txt

echo.
pause