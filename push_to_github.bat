@echo off
chcp 65001 >nul
cd /d "C:\Users\z\WorkBuddy\2026-11-14-05-42-06"
echo ============================================
echo   正在推送代码到 GitHub: lyq155/Astrid
echo ============================================
echo.
git push
if %ERRORLEVEL%==0 goto ok
echo.
echo 首次推送被拒绝，刷新远端后重试...
git fetch origin
git push --force-with-lease
if %ERRORLEVEL%==0 goto ok
echo.
echo 推送失败，请把窗口内容截图发给助手
goto end
:ok
echo.
echo ============================================
echo   推送成功！GitHub Actions 将自动更新数据
echo ============================================
:end
echo.
echo 按任意键关闭窗口...
pause >nul
