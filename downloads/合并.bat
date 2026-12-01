@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在合并项目文档压缩包...
if not exist "APEC项目.zip.part1" (echo 缺少 part1 & pause & exit /b)
if not exist "APEC项目.zip.part2" (echo 缺少 part2 & pause & exit /b)
if not exist "APEC项目.zip.part3" (echo 缺少 part3 & pause & exit /b)
copy /b "APEC项目.zip.part1" + "APEC项目.zip.part2" + "APEC项目.zip.part3" "APEC项目.zip" >nul
echo 合并完成：APEC项目.zip
pause
