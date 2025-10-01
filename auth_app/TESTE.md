# Instruções para Teste da API

## Dados de Teste Disponíveis

### Usuário para Login
- **E-mail**: `teste1@email.com`
- **Senha**: `123456`

## Fluxos de Teste Recomendados

### 1. Primeiro Acesso (Sem Token)
1. Abra o aplicativo
2. A splash screen deve redirecionar para login (não há token salvo)
3. Use as credenciais de teste para fazer login
4. Observe o redirecionamento baseado no role do usuário

### 2. Login com Token Válido
1. Feche e reabra o aplicativo
2. A splash screen deve validar o token existente
3. Se válido, redireciona diretamente para a tela apropriada (User/Admin)

### 3. Logout
1. Em qualquer tela protegida, clique no botão de logout
2. O token deve ser removido
3. O usuário deve ser redirecionado para login

### 4. Funcionalidades por Role

#### Se for USER:
- Visualizar informações pessoais
- Ver lista de cursos
- Criar novos cursos
- Fazer logout

#### Se for ADMIN:
- Acessar dashboard com estatísticas
- Visualizar e criar usuários
- Ver todos os cursos
- Acessar dados administrativos exclusivos
- Fazer logout

## Estrutura de Resposta da API

### Login Response
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "message": "Login successful"
}
```

### User Info (/me)
```json
{
  "id": "user_id",
  "name": "Nome do Usuario",
  "email": "teste1@email.com",
  "role": "USER" // ou "ADMIN"
}
```

## Possíveis Cenários de Erro

### 1. Credenciais Inválidas
- Mensagem de erro será exibida na tela de login
- Usuário permanece na tela de login

### 2. Token Expirado
- Na splash screen, a validação falhará
- Token será removido automaticamente
- Usuário será redirecionado para login

### 3. Erro de Conexão
- Mensagens de erro apropriadas serão exibidas
- Usuário pode tentar novamente

## Observações Importantes

1. **Armazenamento Seguro**: O token é salvo no SharedPreferences do dispositivo
2. **Validação Automática**: A cada inicialização, o token é validado via `/me`
3. **RBAC**: As telas são diferentes baseadas no role do usuário
4. **Logout Seguro**: Remove completamente o token do dispositivo

## Para Desenvolvedores

### Testando com diferentes roles:
- Para testar como admin, você precisaria de credenciais de um usuário com role "ADMIN"
- Para criar um admin, use a rota `POST /users` com um token de admin existente

### Modificando a API Base:
- Altere a constante `baseUrl` em `lib/services/api_service.dart` se necessário