@echo off
chcp 65001 >nul
title 打包安装程序

echo 正在创建安装包...
echo.

:: 确保安装了 PyInstaller
pip show pyinstaller >nul 2>&1 || pip install pyinstaller

:: 打包成单个exe（这个就是安装包）
pyinstaller --onefile --windowed --name "哈吉米的天气预报_Setup" weather_app.py

echo.
echo ✅ 安装包已生成在 dist 文件夹！
echo 将 dist 文件夹中的 exe 文件放到 index.html 同目录下即可
pause