@echo off
title Gerenciador de Personalizações do Windows
color 0A

:MENU
cls
echo ================================================
echo     BLOQUEIO E DESBLOQUEIO DE PERSONALIZACOES
echo ================================================
echo.
echo 1. BLOQUEAR - Tema, papel de parede, protetor de tela, tela de bloqueio
echo 2. DESBLOQUEAR - Restaurar as personalizacoes
echo 0. SAIR
echo.
set /p escolha=Escolha uma opcao (0-2): 

if "%escolha%"=="1" goto BLOQUEAR
if "%escolha%"=="2" goto DESBLOQUEAR
if "%escolha%"=="0" exit
goto MENU

:BLOQUEAR
echo Aplicando bloqueios...

:: Bloquear alteração de papel de parede
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v NoChangingWallPaper /t REG_DWORD /d 1 /f

:: Bloquear acesso à proteção de tela
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v NoDispScrSavPage /t REG_DWORD /d 1 /f

:: Bloquear definição de papel de parede
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v Wallpaper /t REG_DWORD /d 1 /f

:: Bloquear tela de bloqueio
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v NoLockScreen /t REG_DWORD /d 1 /f

:: Bloquear alteração de tema para todos os usuários via HKLM
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v NoThemesTab /t REG_DWORD /d 1 /f

echo.
echo >> BLOQUEIO APLICADO COM SUCESSO <<
pause
goto MENU

:DESBLOQUEAR
echo Revertendo bloqueios...

:: Permitir alteração de papel de parede
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v NoChangingWallPaper /t REG_DWORD /d 0 /f

:: Permitir acesso à proteção de tela
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v NoDispScrSavPage /t REG_DWORD /d 0 /f

:: Permitir definição de papel de parede
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v Wallpaper /t REG_DWORD /d 0 /f

:: Permitir tela de bloqueio
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v NoLockScreen /t REG_DWORD /d 0 /f

:: Permitir alteração de tema para todos os usuários via HKLM
reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v NoThemesTab /t REG_DWORD /d 0 /f

echo.
echo >> DESBLOQUEIO APLICADO COM SUCESSO <<
pause
goto MENU