# 🚀 Como Publicar o Projeto no GitHub

## ⚙️ 1. Configurar Git (PRIMEIRO PASSO)

Substitua pelos seus dados reais:

```bash
# Configure seu nome (use seu nome real)
git config --global user.name "João Silva"

# Configure seu email (use o email da sua conta GitHub)
git config --global user.email "joao.silva@email.com"

# Verificar se foi configurado
git config --list
```

## 📁 2. Inicializar o Repositório

```bash
# Navegar para a pasta do projeto
cd "C:\Users\Aluno 01\Desktop\Atividade-JWT-e-BAC\auth_app"

# Inicializar o repositório Git
git init

# Adicionar todos os arquivos
git add .

# Fazer o primeiro commit
git commit -m "Initial commit: Flutter JWT Auth App"
```

## 🌐 3. Conectar com GitHub

### Opção A: Criar repositório no GitHub primeiro
1. Vá em [github.com](https://github.com)
2. Clique em "New repository"
3. Nome: `flutter-jwt-auth-app`
4. Deixe público ou privado (sua escolha)
5. **NÃO** marque "Initialize with README"
6. Clique "Create repository"

### Opção B: Comandos para conectar
```bash
# Adicionar o repositório remoto (substitua USERNAME pelo seu usuário GitHub)
git remote add origin https://github.com/SEU-USERNAME/flutter-jwt-auth-app.git

# Fazer push para GitHub
git push -u origin main
```

## 🔐 4. Autenticação

### Se pedir senha, use Personal Access Token:
1. No GitHub: Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token → Selecione "repo" → Generate token
3. **Copie o token** (não conseguirá ver novamente)
4. Use o token como senha quando o Git pedir

### Ou configure Token permanentemente:
```bash
git config --global credential.helper store
```

## 📋 5. Comandos Resumidos

```bash
# Configurar (substitua pelos seus dados)
git config --global user.name "Seu Nome"
git config --global user.email "seu-email@exemplo.com"

# Inicializar e fazer primeiro commit
cd "C:\Users\Aluno 01\Desktop\Atividade-JWT-e-BAC\auth_app"
git init
git add .
git commit -m "Initial commit: Flutter JWT Auth App"

# Conectar com GitHub (substitua SEU-USERNAME)
git remote add origin https://github.com/SEU-USERNAME/flutter-jwt-auth-app.git
git push -u origin main
```

## ⚠️ Possíveis Problemas e Soluções

### Erro: "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/SEU-USERNAME/REPO-NAME.git
```

### Erro: "failed to push some refs"
```bash
git pull origin main --allow-unrelated-histories
git push origin main
```

### Erro: "branch 'main' doesn't exist"
```bash
git branch -M main
git push -u origin main
```

## 📝 Para Atualizações Futuras

```bash
# Adicionar mudanças
git add .

# Fazer commit
git commit -m "Descrição das mudanças"

# Enviar para GitHub
git push
```

## 🎯 Dica Important

- Use o **mesmo email** da sua conta GitHub
- Para projetos privados, você pode precisar configurar SSH keys
- Se aparecer editor (vim), pressione ESC e digite `:wq` para sair