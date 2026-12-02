@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
title GTA 5 Enhanced Türkçe Yama Yöneticisi

rem ---------- Renk kodlari (Windows 10/11) ----------
for /f %%E in ('echo prompt $E ^| cmd') do set "ESC=%%E"
set "R=!ESC![91m"
set "G=!ESC![92m"
set "Y=!ESC![93m"
set "B=!ESC![94m"
set "M=!ESC![95m"
set "C=!ESC![96m"
set "W=!ESC![0m"
set "BD=!ESC![1m"

set "URL=https://gtatr.com/indir/gtatr-universal-turkce-yama/"
set "PTRDIR=%APPDATA%\GTA5_TR_Yama"
set "KURULUM="
set "GAME="
set "DEPO="

call :LOAD

rem ---------- Ilk acilis: yama kurulu mu? ----------
if not "!KURULUM!"=="1" (
    call :BASLIK
    echo  !Y!GTA 5 Enhanced Türkçe Yama bilgisayarınızda kurulu mu?!W!
    echo.
    echo   !G![E]!W! Evet, kurulu     !R![H]!W! Hayır, indirip kur
    choice /c EH /n >nul
    if errorlevel 2 (
        call :INSTALL
    ) else (
        set "KURULUM=1"
    )
)

rem ---------- Oyun konumu ve depo klasoru ----------
call :ASKGAME
call :ASKDEPO
call :SAVE

:MENU
call :DURUM
call :BASLIK
echo  !C!Oyun konumu :!W! !GAME!
echo  !C!Depo klasörü:!W! !DEPO!
echo.
if "!ACIK!"=="1" (
    echo  !C!Yama durumu :!W! !G!!BD!AÇIK ^(Tek Oyunculu^)!W!
) else (
    echo  !C!Yama durumu :!W! !R!!BD!KAPALI ^(GTA Online^)!W!
)
echo.
echo  !B!--------------------------------------------!W!
echo   !G![1]!W! Türkçe Yama Açma ^(Tek Oyunculu^)
echo   !R![2]!W! Türkçe Yama Kapatma ^(GTA Online^)
echo   !Y![3]!W! Oyun konumunu değiştir
echo   !Y![4]!W! Depo klasörünü değiştir
echo   !M![5]!W! Çıkış
echo  !B!--------------------------------------------!W!
choice /c 12345 /n >nul
if errorlevel 5 goto BITIR
if errorlevel 4 goto DEPODEGIS
if errorlevel 3 goto OYUNDEGIS
if errorlevel 2 goto KAPAT
if errorlevel 1 goto AC
goto MENU

rem ================= YAMA ACMA =================
:AC
echo.
if "!ACIK!"=="1" (
    echo  !Y!Yama zaten açık.!W!
    goto DUR
)
set "EKSIK=0"
for %%F in (args.txt xinput1_4.dll) do (
    if not exist "!GAME!\%%F" if not exist "!YAMA!\%%F" set "EKSIK=1"
)
if "!EKSIK!"=="1" (
    echo  !R!HATA:!W! Depodaki yama klasöründe args.txt ve xinput1_4.dll bulunamadı:
    echo  !YAMA!
    echo  Yama dosyalarını bu klasöre koyup tekrar deneyin.
    goto DUR
)
set "HATAVAR=0"
for %%F in (args.txt xinput1_4.dll) do (
    if exist "!YAMA!\%%F" move /y "!YAMA!\%%F" "!GAME!\%%F" >nul || set "HATAVAR=1"
)
if "!HATAVAR!"=="1" (
    echo  !R!HATA:!W! Dosyalar taşınamadı. Scripti "Yönetici olarak çalıştır" ile deneyin.
    goto DUR
)
echo  !G!Türkçe yama AÇILDI.!W! Tek oyunculu modda oynayabilirsiniz.
echo  ^(Dosyalar depodan oyun klasörüne taşındı.^)
goto DUR

rem ================= YAMA KAPATMA =================
:KAPAT
echo.
set "TASINAN=0"
set "HATAVAR=0"
for %%F in (args.txt xinput1_4.dll) do (
    if exist "!GAME!\%%F" (
        move /y "!GAME!\%%F" "!YAMA!\%%F" >nul && set "TASINAN=1" || set "HATAVAR=1"
    )
)
if "!HATAVAR!"=="1" (
    echo  !R!HATA:!W! Dosyalar taşınamadı. Scripti "Yönetici olarak çalıştır" ile deneyin.
    goto DUR
)
if "!TASINAN!"=="0" (
    echo  !Y!Yama zaten kapalı.!W! ^(Oyun klasöründe yama dosyası yok.^)
    goto DUR
)
echo  !R!Türkçe yama KAPATILDI.!W! GTA Online için güvenle girebilirsiniz.
echo  ^(Dosyalar oyun klasöründen depoya taşındı.^)
goto DUR

:DUR
echo.
echo  !B!Menüye dönmek için bir tuşa basın...!W!
pause >nul
goto MENU

rem ================= KONUM DEGISTIRME =================
:OYUNDEGIS
set "GAME="
call :ASKGAME
call :SAVE
goto MENU

:DEPODEGIS
set "OLDDEPO=!DEPO!"
set "OLDYAMA=!YAMA!"
set "DEPO="
call :ASKDEPO
if /i not "!OLDDEPO!"=="!DEPO!" (
    echo.
    echo  !Y!Eski depodaki dosyalar yeni depoya taşınıyor...!W!
    if exist "!OLDYAMA!\" move /y "!OLDYAMA!\*" "!YAMA!\" >nul 2>&1
    if exist "!OLDDEPO!\yama-ayar.ini" del /f /q "!OLDDEPO!\yama-ayar.ini" >nul 2>&1
    echo  !G!Tamamlandı.!W! Eski klasör silinmedi, isterseniz elle silebilirsiniz.
    pause >nul
)
call :SAVE
goto MENU

:BITIR
echo.
echo  !M!Görüşmek üzere!!W!
timeout /t 1 >nul
endlocal
exit /b 0

rem ================= ALT RUTINLER =================
:BASLIK
cls
echo.
echo  !C!============================================!W!
echo  !BD!!Y!    GTA 5 Enhanced Türkçe Yama Yöneticisi!W!
echo  !C!============================================!W!
echo.
exit /b 0

:DURUM
set "ACIK=0"
if exist "!GAME!\args.txt" if exist "!GAME!\xinput1_4.dll" set "ACIK=1"
exit /b 0

:YOLLAR
set "YAMA=!DEPO!\TR_Yama_Dosyalari"
set "INDIR=!DEPO!\Indirilenler"
exit /b 0

:KLASORLER
call :YOLLAR
if not exist "!DEPO!\" md "!DEPO!" 2>nul
if not exist "!YAMA!\" md "!YAMA!" 2>nul
if not exist "!INDIR!\" md "!INDIR!" 2>nul
if not exist "!PTRDIR!\" md "!PTRDIR!" 2>nul
> "!PTRDIR!\depo_yolu.txt" echo !DEPO!
exit /b 0

:LOAD
if exist "!PTRDIR!\depo_yolu.txt" set /p "DEPO="<"!PTRDIR!\depo_yolu.txt"
if not defined DEPO exit /b 0
call :YOLLAR
if not exist "!DEPO!\yama-ayar.ini" exit /b 0
for /f "usebackq tokens=1,* delims==" %%A in ("!DEPO!\yama-ayar.ini") do (
    if /i "%%A"=="KURULUM" set "KURULUM=%%B"
    if /i "%%A"=="GAME" set "GAME=%%B"
)
exit /b 0

:SAVE
if not defined DEPO exit /b 0
> "!DEPO!\yama-ayar.ini" (
    echo KURULUM=!KURULUM!
    echo GAME=!GAME!
)
exit /b 0

:ASKGAME
set "IN="
call :BASLIK
if defined GAME echo  Kayıtlı oyun konumu: !GAME!  ^(Enter = aynı kalsın^)
set /p "IN= !Y!GTA 5 Enhanced oyun klasörü:!W! "
if defined IN (
    set "IN=!IN:"=!"
    set "GAME=!IN!"
)
if not defined GAME goto ASKGAME
if "!GAME:~-1!"=="\" set "GAME=!GAME:~0,-1!"
if not exist "!GAME!\" (
    echo  !R!Bu klasör bulunamadı, tekrar deneyin.!W!
    timeout /t 2 >nul
    set "GAME="
    goto ASKGAME
)
exit /b 0

:ASKDEPO
if defined DEPO if exist "!DEPO!\" (
    call :KLASORLER
    exit /b 0
)
:ASKDEPO2
set "IN="
call :BASLIK
echo  Yama dosyalarının saklanacağı ana depo klasörünü girin.
echo  Klasör ve alt klasörleri otomatik oluşturulur.
echo  !C!Örnek:!W! D:\GTA5_TR_Yama
echo.
set /p "IN= !Y!Depo klasörü:!W! "
if defined IN set "IN=!IN:"=!"
if not defined IN goto ASKDEPO2
set "DEPO=!IN!"
if "!DEPO:~-1!"=="\" set "DEPO=!DEPO:~0,-1!"
call :KLASORLER
if not exist "!YAMA!\" (
    echo  !R!Klasör oluşturulamadı, tekrar deneyin.!W!
    timeout /t 2 >nul
    set "DEPO="
    goto ASKDEPO2
)
exit /b 0

:INSTALL
call :ASKDEPO
echo.
echo  !Y!Yama indiriliyor, lütfen bekleyin...!W!
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri '!URL!' -OutFile '!INDIR!\yama.bin' -UseBasicParsing; exit 0 } catch { Write-Host $_.Exception.Message; exit 1 }"
if errorlevel 1 (
    echo  !R!HATA: İndirme başarısız oldu. İnternet bağlantınızı kontrol edin.!W!
    pause
    exit /b 1
)

rem Indirilen dosyanin turunu basligindan tespit et
set "TIP="
for /f "usebackq" %%T in (`powershell -NoProfile -Command "$b=[IO.File]::ReadAllBytes('!INDIR!\yama.bin')[0..3]; if($b[0] -eq 0x50 -and $b[1] -eq 0x4B){'zip'}elseif($b[0] -eq 0x4D -and $b[1] -eq 0x5A){'exe'}elseif($b[0] -eq 0x52 -and $b[1] -eq 0x61){'rar'}else{'bilinmiyor'}"`) do set "TIP=%%T"

if "!TIP!"=="zip" (
    move /y "!INDIR!\yama.bin" "!INDIR!\yama.zip" >nul
    if exist "!INDIR!\ex" rd /s /q "!INDIR!\ex"
    powershell -NoProfile -Command "Expand-Archive -LiteralPath '!INDIR!\yama.zip' -DestinationPath '!INDIR!\ex' -Force; Get-ChildItem -Path '!INDIR!\ex' -Recurse -Include 'args.txt','xinput1_4.dll' | Move-Item -Destination '!YAMA!' -Force"
    if exist "!YAMA!\args.txt" if exist "!YAMA!\xinput1_4.dll" (
        rd /s /q "!INDIR!\ex" >nul 2>&1
        echo  !G!Yama indirildi ve depodaki yama klasörüne yerleştirildi.!W!
        set "KURULUM=1"
        timeout /t 2 >nul
        exit /b 0
    )
    echo  !Y!Arşiv açıldı fakat args.txt / xinput1_4.dll bulunamadı.!W!
    echo  Arşiv içeriği: !INDIR!\ex
    echo  Dosyaları elle !YAMA! klasörüne taşıyın.
    explorer "!INDIR!\ex"
    set "KURULUM=1"
    pause
    exit /b 0
)

if "!TIP!"=="exe" (
    move /y "!INDIR!\yama.bin" "!INDIR!\yama_kurulum.exe" >nul
    echo  !Y!Yama kurulum programı başlatılıyor. Kurulumu tamamlayın...!W!
    start "" /wait "!INDIR!\yama_kurulum.exe"
    echo.
    echo  Kurulum yama dosyalarını oyun klasörüne attıysa "Kapatma" seçeneği
    echo  onları otomatik olarak depodaki yama klasörüne taşır.
    echo  Dosyalar başka bir yere kurulduysa args.txt ve xinput1_4.dll'yi
    echo  !YAMA! klasörüne taşıyın.
    set "KURULUM=1"
    pause
    exit /b 0
)

if "!TIP!"=="rar" (
    move /y "!INDIR!\yama.bin" "!INDIR!\yama.rar" >nul
    echo  !Y!İndirilen dosya RAR arşivi, otomatik açılamıyor.!W!
    echo  WinRAR/7-Zip ile açıp args.txt ve xinput1_4.dll dosyalarını
    echo  !YAMA! klasörüne taşıyın.
    explorer "!INDIR!"
    set "KURULUM=1"
    pause
    exit /b 0
)

echo  !R!HATA: İndirilen dosyanın türü anlaşılamadı. Yamayı siteden elle indirin.!W!
pause
exit /b 1
