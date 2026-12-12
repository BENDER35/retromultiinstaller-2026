@echo off
rem Lanzador Windows para Multi retro utils installer (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0retromultiinstaller-2026.ps1" %*
exit /b %ERRORLEVEL%
