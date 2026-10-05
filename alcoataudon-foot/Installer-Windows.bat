@echo off
REM Cree l'icone "AL Coataudon Foot" sur le bureau Windows.
REM Le site est copie dans %LOCALAPPDATA%\AL Coataudon Foot, seul le raccourci va sur le bureau.
setlocal
set "SRC=%~dp0"
set "DEST=%LOCALAPPDATA%\AL Coataudon Foot"

if not exist "%DEST%" mkdir "%DEST%"
xcopy "%SRC%index.html" "%DEST%\" /Y >nul
xcopy "%SRC%icone" "%DEST%\icone\" /E /I /Y >nul
if exist "%SRC%images" xcopy "%SRC%images" "%DEST%\images\" /E /I /Y >nul

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$d=[Environment]::GetFolderPath('Desktop');" ^
  "$s=(New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $d 'AL Coataudon Foot.lnk'));" ^
  "$s.TargetPath='%DEST%\index.html';" ^
  "$s.IconLocation='%DEST%\icone\alc.ico,0';" ^
  "$s.Description='AL Coataudon Foot - Tango et Noir depuis 1966';" ^
  "$s.Save()"

echo.
echo  L'icone "AL Coataudon Foot" a ete ajoutee sur votre bureau.
echo.
start "" "%DEST%\index.html"
pause
