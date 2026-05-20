@echo off
cls
title 一键修改PPT导出图片分辨率
:MENU
cls
COLOR 0A
ECHO.               一键修改PPT导出图片分辨率 ________ LEE制作！
ECHO.========================================================================
ECHO.       请选择offce 版本：
ECHO.           
ECHO.                 1. office 2016 /office 2019
ECHO.                 2. office 2013
ECHO.                 3. office 2010                        
ECHO.                 0.  退出                    
ECHO.========================================================================
ECHO.请输入您的选择：1、2、3、0（按回车键）

set /p ID=
if "%id%"=="1" goto cmd1
if "%id%"=="2" goto cmd2
if "%id%"=="3" goto cmd3
if "%id%"=="0" goto cmd0
:cmd1
ECHO.请输入想要导出的图片分辨率dpi（默认修改为500dpi):
set /p index=
if  not "%index%"=="" (
reg add HKCU\SOFTWARE\Microsoft\Office\16.0\PowerPoint\Options /v ExportBitmapResolution /t REG_DWORD /d %index% /f
ECHO.  
ECHO.  如提示“操作成功完成”则成功修改，否则请检查版本，或以管理身份运行
)ELSE (reg add HKCU\SOFTWARE\Microsoft\Office\16.0\PowerPoint\Options /v ExportBitmapResolution /t REG_DWORD /d 500 /f
ECHO.  
ECHO.  如提示“操作成功完成”则成功修改，否则请检查版本，或以管理身份运行)
set /p index=""
pause
ECHO. 按任意键退出
GOTO MENU
:cmd2
ECHO.请输入想要导出的图片分辨率dpi（默认修改为300dpi):
set /p index=
if  not "%index%"=="" (
reg add HKCU\SOFTWARE\Microsoft\Office\15.0\PowerPoint\Options /v ExportBitmapResolution /t REG_DWORD /d %index% /f
ECHO.  
ECHO.  如提示“操作成功完成”则成功修改，否则请检查版本，或以管理身份运行
)ELSE (reg add HKCU\SOFTWARE\Microsoft\Office\15.0\PowerPoint\Options /v ExportBitmapResolution /t REG_DWORD /d 500 /f
ECHO.  
ECHO.  如提示“操作成功完成”则成功修改，否则请检查版本，或以管理身份运行)
ECHO. 按任意键退出
GOTO MENU
:cmd3
ECHO.请输入想要导出的图片分辨率dpi（默认修改为300dpi):
set /p index=
if  not "%index%"=="" (
reg add HKCU\SOFTWARE\Microsoft\Office\14.0\PowerPoint\Options /v ExportBitmapResolution /t REG_DWORD /d %index% /f
ECHO.  
ECHO.  如提示“操作成功完成”则成功修改，否则请检查版本，或以管理身份运行
)ELSE (reg add HKCU\SOFTWARE\Microsoft\Office\14.0\PowerPoint\Options /v ExportBitmapResolution /t REG_DWORD /d 500 /f
ECHO.  
ECHO.  如提示“操作成功完成”则成功修改，否则请检查版本，或以管理身份运行)
ECHO. 按任意键退出
GOTO MENU
:cmd0
Exit
