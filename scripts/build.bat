@echo off

:: Run from project root regardless of where the script is called from
cd /d "%~dp0.."

:: Add node_modules\.bin to PATH for local tools (rimraf, webpack, bestzip)
set PATH=%CD%\node_modules\.bin;%PATH%

:: Check if an argument is provided
if "%~1"=="" goto :usage
if "%~1"=="chrome" goto :chrome
if "%~1"=="firefox" goto :firefox
goto :invalid

:usage
echo Usage: %~nx0 {chrome^|firefox}
exit /b 1

:invalid
echo Invalid argument: %~1
echo Usage: %~nx0 {chrome^|firefox}
exit /b 1

:chrome
call rimraf dist
move public\manifest-firefox.json manifest-firefox.json
goto :build

:firefox
call rimraf dist
move public\manifest.json manifest.json
move public\manifest-firefox.json public\manifest.json
goto :build

:build
call webpack --config webpack/webpack.prod.js
if errorlevel 1 (
  echo Webpack build failed
  goto :restore
)

cd dist
call bestzip ..\ZenHordesArma.%~1.zip *
if errorlevel 1 echo Bestzip failed
cd ..

:restore
if "%~1"=="chrome" (
  move manifest-firefox.json public\manifest-firefox.json
)
if "%~1"=="firefox" (
  move public\manifest.json public\manifest-firefox.json
  move manifest.json public\manifest.json
)
