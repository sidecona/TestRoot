@echo off
setlocal

git submodule update --init --recursive || exit /b 1

echo.
echo Submodules:
git submodule status --recursive

echo.
rem foreach runs the command inside each submodule directory (nested ones included)
git submodule foreach --recursive "git switch main || echo WARNING: could not switch $displaypath to main"

endlocal
