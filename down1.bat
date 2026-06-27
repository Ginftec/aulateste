@echo off
setlocal
::: Inicial
set Dirt=C:\Temp
set UrlPrg="https://raw.githubusercontent.com/leachim6/hello-world/refs/heads/main/b/Batch.bat"
set Arq=%Dirt%\batch.bat
powershell -Command "Invoke-WebRequest -Uri '%UrlPrg%' -OutFile '%Arq%'"
endlocal