@echo off
rem Uninstall OneDrive using the official Microsoft installer that ships with Windows.
taskkill /f /im OneDrive.exe >nul 2>&1

if exist "%SystemRoot%\SysWOW64\OneDriveSetup.exe" (
    "%SystemRoot%\SysWOW64\OneDriveSetup.exe" /uninstall
) else if exist "%SystemRoot%\System32\OneDriveSetup.exe" (
    "%SystemRoot%\System32\OneDriveSetup.exe" /uninstall
)

rem Remove the Start menu shortcut left behind
del /f /q "%AppData%\Microsoft\Windows\Start Menu\Programs\OneDrive.lnk" >nul 2>&1

exit /b 0
