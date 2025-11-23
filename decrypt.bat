@echo off
title Cisco Type 7 Decryptor
color 0a
cls
echo ----------------------------------------------
echo    Cisco Type 7 Password Decryptor (CMD)
echo ----------------------------------------------
echo.

:start
set "hash="
set /p "hash=Sifreli Hash Degerini Girin (orn: 01100F175804): "

if "%hash%"=="" goto start

:: PowerShell araciligiyla Type 7 cozme islemi (XOR mantigi)
powershell -NoProfile -Command "$h='%hash%'; $k='dsfd;kfoA,.iyewrkldJKDHSUBsgvca69834ncxv9873254k;fg87'; try { $s=[int]$h.Substring(0,2); $r=''; for($i=2; $i -lt $h.Length; $i+=2){ $v=[Convert]::ToInt32($h.Substring($i,2),16); $r+=[char]($v -bxor [byte][char]$k[$s++]) }; Write-Host \"`nCOZULEN SIFRE: $r\" -ForegroundColor Cyan } catch { Write-Host \"`nHatali format.\" -ForegroundColor Red }"

echo.
echo ----------------------------------------------
pause
cls
goto start