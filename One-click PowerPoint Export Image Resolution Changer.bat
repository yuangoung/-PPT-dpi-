@echo off
setlocal EnableExtensions
cls
title One-click PowerPoint Export Image DPI Resolution Changer

:MENU
cls
color 0A
echo.
echo.        One-click PowerPoint Export Image Resolution Changer
echo.========================================================================
echo.        Please select your Office / PowerPoint version:
echo.
echo.          1. Microsoft 365 / Office 2024 / Office 2021 / Office 2019 / Office 2016
echo.          2. Office 2013
echo.          3. Office 2010
echo.          0. Exit
echo.========================================================================
echo.
set /p ID=Enter your choice 1, 2, 3, or 0, then press Enter: 

if "%ID%"=="1" goto OFFICE16
if "%ID%"=="2" goto OFFICE15
if "%ID%"=="3" goto OFFICE14
if "%ID%"=="0" goto EXIT

echo.
echo Invalid choice. Please try again.
pause
goto MENU

:OFFICE16
call :SET_DPI "16.0" "Microsoft 365 / Office 2024 / Office 2021 / Office 2019 / Office 2016" "Export Image DPI Resolution 500"
goto MENU

:OFFICE15
call :SET_DPI "15.0" "Office 2013" "Export Image DPI Resolution 300"
goto MENU

:OFFICE14
call :SET_DPI "14.0" "Office 2010" "Export Image DPI Resolution 300"
goto MENU

:SET_DPI
cls
echo.
echo Selected version: %~2
echo Registry path: HKCU\SOFTWARE\Microsoft\Office\%~1\PowerPoint\Options
echo.
echo Enter the desired export image resolution in DPI.
echo Press Enter to use the default value: %~3 DPI
echo.
set "DPI="
set /p DPI=Export Image DPI Resolution (now): 

if "%DPI%"=="" set "DPI=%~3"

echo.
echo Applying setting...
reg add "HKCU\SOFTWARE\Microsoft\Office\%~1\PowerPoint\Options" /v ExportBitmapResolution /t REG_DWORD /d %DPI% /f

echo.
if errorlevel 1 (
    echo Failed to update the registry.
    echo Please check your Office version, DPI value, or run this file as administrator.
) else (
    echo Operation completed successfully.
    echo PowerPoint export image resolution has been set to %DPI% DPI.
)

echo.
echo Please restart PowerPoint for the change to take effect.
echo.
pause
exit /b

:EXIT
endlocal
exit