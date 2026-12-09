@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "SCRIPT_DIR=%~dp0"
if "%SCRIPT_DIR:~-1%"=="\" set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
for %%I in ("%SCRIPT_DIR%\..") do set "REPO_ROOT=%%~fI"
set "SKILL_NAME=pcs-grid-forming-tutor"
set "SRC_DIR=%REPO_ROOT%\%SKILL_NAME%"

echo ============================================================
echo   PCS 构网专属导师 Skill 一键安装工具 (Windows 原生批处理)
echo ============================================================
echo.

if not exist "%SRC_DIR%\SKILL.md" (
    set "ERR_MSG=未找到源 Skill 文件：%SRC_DIR%\SKILL.md。请整目录解压后重试，勿单独移动脚本。"
    goto :FAIL
)

echo 请选择安装目标位置：
echo   [1] Antigravity 全局目录（推荐，所有项目生效）
echo       %USERPROFILE%\.gemini\config\skills\%SKILL_NAME%
echo   [2] Claude Code 全局目录
echo       %USERPROFILE%\.claude\skills\%SKILL_NAME%
echo   [3] 当前工作目录项目级（团队共享）
echo       %CD%\.agents\skills\%SKILL_NAME%
echo   [4] 手动输入自定义父目录
echo.
set "CHOICE="
set /p "CHOICE=请输入数字 [1-4]（直接回车默认选 1）: "
if "%CHOICE%"=="" set "CHOICE=1"

if "%CHOICE%"=="1" (
    set "TARGET_PARENT=%USERPROFILE%\.gemini\config\skills"
) else if "%CHOICE%"=="2" (
    set "TARGET_PARENT=%USERPROFILE%\.claude\skills"
) else if "%CHOICE%"=="3" (
    set "TARGET_PARENT=%CD%\.agents\skills"
) else if "%CHOICE%"=="4" (
    set "TARGET_PARENT="
    set /p "TARGET_PARENT=请输入目标父目录路径（末尾无需加 %SKILL_NAME%）: "
) else (
    set "ERR_MSG=无效的菜单选项：%CHOICE%，请输入 1 到 4。"
    goto :FAIL
)

set "TARGET_PARENT=%TARGET_PARENT:"=%"
if "%TARGET_PARENT%"=="" (
    set "ERR_MSG=目标路径不能为空。"
    goto :FAIL
)
if "%TARGET_PARENT:~-1%"=="\" set "TARGET_PARENT=%TARGET_PARENT:~0,-1%"

for %%A in ("%TARGET_PARENT%") do set "LAST_SEG=%%~nxA"
if /I "%LAST_SEG%"=="%SKILL_NAME%" (
    set "DEST_DIR=%TARGET_PARENT%"
) else (
    set "DEST_DIR=%TARGET_PARENT%\%SKILL_NAME%"
)

echo.
echo 正在安装到：%DEST_DIR%
if not exist "%DEST_DIR%" (
    mkdir "%DEST_DIR%"
    if errorlevel 1 (
        set "ERR_MSG=创建目标目录失败：%DEST_DIR%。请检查写入权限或路径是否合法。"
        goto :FAIL
    )
)

xcopy "%SRC_DIR%\*" "%DEST_DIR%\" /E /I /Y /Q >nul
if errorlevel 1 (
    set "ERR_MSG=复制文件到 %DEST_DIR% 时出错（xcopy 返回非零退出码）。"
    goto :FAIL
)

if not exist "%DEST_DIR%\SKILL.md" (
    set "ERR_MSG=安装后校验失败：缺少 %DEST_DIR%\SKILL.md。"
    goto :FAIL
)
if not exist "%DEST_DIR%\references\curriculum-48-lessons.md" (
    set "ERR_MSG=安装后校验失败：缺少 %DEST_DIR%\references\curriculum-48-lessons.md。"
    goto :FAIL
)

echo.
echo [成功] 已完成安装并校验核心文件完整性！
echo 安装路径：%DEST_DIR%
echo.
echo 使用提示：新开一个对话，输入以下内容即可触发：
echo   用 pcs-grid-forming-tutor 从第 1 课开始系统带我学 PCS 构网（偏物理直觉）。
echo.
pause
exit /b 0

:FAIL
echo.
echo [错误] !ERR_MSG!
echo.
mshta "javascript:var sh=new ActiveXObject('WScript.Shell');sh.Popup('安装失败：!ERR_MSG!',0,'PCS 构网 Skill 安装错误',16);close();" 2>nul
pause
exit /b 1