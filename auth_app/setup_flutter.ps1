# Script para configurar o Flutter permanentemente no Windows

Write-Host "=== Configuração do Flutter no Windows ===" -ForegroundColor Green

# Verificar se o Flutter existe
$flutterPath = "C:\Users\Aluno 01\Downloads\flutter\bin"
if (Test-Path $flutterPath) {
    Write-Host "✓ Flutter encontrado em: $flutterPath" -ForegroundColor Green
    
    # Obter o PATH atual do usuário
    $currentPath = [Environment]::GetEnvironmentVariable("PATH", [EnvironmentVariableTarget]::User)
    
    # Verificar se o Flutter já está no PATH
    if ($currentPath -notlike "*$flutterPath*") {
        Write-Host "Adicionando Flutter ao PATH do usuário..." -ForegroundColor Yellow
        
        # Adicionar Flutter ao PATH do usuário
        $newPath = $flutterPath + ";" + $currentPath
        [Environment]::SetEnvironmentVariable("PATH", $newPath, [EnvironmentVariableTarget]::User)
        
        Write-Host "✓ Flutter adicionado ao PATH permanentemente!" -ForegroundColor Green
        Write-Host "Reinicie o PowerShell ou VS Code para aplicar as mudanças." -ForegroundColor Cyan
    } else {
        Write-Host "✓ Flutter já está no PATH" -ForegroundColor Green
    }
    
    # Adicionar ao PATH da sessão atual também
    $env:PATH = "$flutterPath;" + $env:PATH
    Write-Host "✓ Flutter adicionado ao PATH da sessão atual" -ForegroundColor Green
    
} else {
    Write-Host "✗ Flutter não encontrado em: $flutterPath" -ForegroundColor Red
    Write-Host "Verifique se o Flutter está instalado corretamente." -ForegroundColor Yellow
}

Write-Host "`n=== Testando Flutter ===" -ForegroundColor Green
try {
    flutter --version
    Write-Host "✓ Flutter está funcionando!" -ForegroundColor Green
} catch {
    Write-Host "✗ Erro ao executar Flutter: $_" -ForegroundColor Red
}