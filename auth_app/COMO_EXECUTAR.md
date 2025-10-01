# 🚀 Guia Completo: Como Executar o Projeto Flutter

## ❌ Problema Identificado
O Flutter está instalado em `C:\Users\Aluno 01\Downloads\flutter\bin\`, mas não está no PATH do sistema, por isso o comando `flutter` não é reconhecido.

## ✅ Soluções

### Opção 1: Configurar PATH Permanentemente (RECOMENDADO)

1. **Abra o Painel de Controle do Windows**
2. Vá em **Sistema e Segurança** > **Sistema** > **Configurações avançadas do sistema**
3. Clique em **Variáveis de Ambiente**
4. Na seção **Variáveis do usuário**, selecione **PATH** e clique em **Editar**
5. Clique em **Novo** e adicione: `C:\Users\Aluno 01\Downloads\flutter\bin`
6. Clique em **OK** para salvar
7. **Reinicie o VS Code ou abra um novo PowerShell**

### Opção 2: Usar Script Batch (ALTERNATIVA RÁPIDA)

1. Execute o arquivo `setup_flutter.bat` que criei na pasta do projeto:
   ```cmd
   .\setup_flutter.bat
   ```
2. **Reinicie o VS Code** após executar

### Opção 3: Comando Temporário (PARA CADA SESSÃO)

No PowerShell, execute sempre antes de usar Flutter:
```powershell
$env:PATH = "C:\Users\Aluno 01\Downloads\flutter\bin;" + $env:PATH
```

## 🏃‍♂️ Como Executar o Projeto

Após configurar o PATH, execute os comandos na pasta do projeto:

```bash
# 1. Navegar para a pasta do projeto
cd "C:\Users\Aluno 01\Desktop\Atividade-JWT-e-BAC\auth_app"

# 2. Baixar dependências
flutter pub get

# 3. Executar no Chrome (WEB)
flutter run -d chrome

# OU executar no Edge (WEB)
flutter run -d edge

# OU executar no Windows (DESKTOP) - se disponível
flutter run -d windows
```

## 📱 Dispositivos Disponíveis

Segundo o `flutter devices`, você tem:
- ✅ **Chrome** - Melhor opção para testar
- ✅ **Edge** - Alternativa ao Chrome  
- ✅ **Windows Desktop** - Pode não funcionar sem Visual Studio

## 🔧 Comandos Úteis

```bash
# Verificar se Flutter está funcionando
flutter --version

# Ver dispositivos disponíveis
flutter devices

# Verificar problemas
flutter doctor

# Analisar código
flutter analyze

# Atualizar dependências
flutter pub upgrade
```

## 🎯 Para Testar o App

Após executar `flutter run -d chrome`, o navegador abrirá automaticamente com o app.

**Credenciais de teste:**
- **E-mail**: `teste1@email.com`
- **Senha**: `123456`

## 🛠️ Solução de Problemas

### Se ainda der erro de "flutter não reconhecido":
1. Verifique se o Flutter existe: `Test-Path "C:\Users\Aluno 01\Downloads\flutter\bin\flutter.bat"`
2. Execute: `$env:PATH = "C:\Users\Aluno 01\Downloads\flutter\bin;" + $env:PATH`
3. Teste: `flutter --version`

### Se der erro de compilação:
1. Execute: `flutter clean`
2. Execute: `flutter pub get`
3. Execute: `flutter run -d chrome`

### Se der erro de porta ocupada:
Use uma porta diferente: `flutter run -d chrome --web-port=8081`

## 🎉 Resultado Esperado

Quando funcionar, você verá:
1. **Splash Screen** com verificação de autenticação
2. **Tela de Login** (se não houver token)
3. **Home do Usuário** ou **Painel Admin** (após login baseado no role)

## 📋 Funcionalidades do App

- ✅ Login com JWT
- ✅ Splash Screen com validação de token
- ✅ RBAC (controle baseado em roles)
- ✅ Tela específica para USER
- ✅ Painel administrativo para ADMIN
- ✅ Logout seguro
- ✅ Gestão de cursos
- ✅ Gestão de usuários (admin)

---

**💡 Dica**: Execute o `setup_flutter.bat` e reinicie o VS Code para uma configuração mais fácil!