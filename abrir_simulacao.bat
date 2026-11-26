@echo off
cd /d "%~dp0"
set "JAVAW="

rem 1) Java no PATH
for /f "delims=" %%J in ('where javaw 2^>nul') do if not defined JAVAW set "JAVAW=%%J"

rem 2) JAVA_HOME
if not defined JAVAW if defined JAVA_HOME if exist "%JAVA_HOME%\bin\javaw.exe" set "JAVAW=%JAVA_HOME%\bin\javaw.exe"

rem 3) Pastas comuns de instalacao (qualquer versao)
if not defined JAVAW for /d %%D in ("%LOCALAPPDATA%\Programs\Eclipse Adoptium\*" "%ProgramFiles%\Eclipse Adoptium\*" "%ProgramFiles%\Java\*" "%ProgramFiles%\Microsoft\jdk-*") do if not defined JAVAW if exist "%%~D\bin\javaw.exe" set "JAVAW=%%~D\bin\javaw.exe"

if not defined JAVAW (
  echo Java nao encontrado. Instale o Java 21 em https://adoptium.net e rode este arquivo de novo.
  pause
  exit /b 1
)

start "" "%JAVAW%" -jar "logisim\logisim-evolution-5.0.0-all.jar" "seletor_audio.circ"
