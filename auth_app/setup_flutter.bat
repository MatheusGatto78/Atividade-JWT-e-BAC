@echo off
echo === Configurando Flutter no Windows ===

echo Adicionando Flutter ao PATH do usuario...
setx PATH "C:\Users\Aluno 01\Downloads\flutter\bin;%PATH%"

echo.
echo ✓ Flutter configurado com sucesso!
echo.
echo IMPORTANTE: 
echo 1. Feche e reabra o PowerShell/CMD para aplicar as mudancas
echo 2. Ou reinicie o VS Code
echo.
echo Para testar, execute: flutter --version
echo.
pause