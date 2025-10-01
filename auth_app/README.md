# Auth App - JWT & RBAC Flutter

Este é um aplicativo Flutter que implementa autenticação JWT (JSON Web Token) e RBAC (Role-Based Access Control) com integração à API fornecida.

## Funcionalidades Implementadas

### ✅ Tela de Login
- Campos de e-mail e senha
- Validação de formulário
- Salvamento seguro do token no dispositivo
- Tratamento de erros de autenticação

### ✅ Splash Screen
- Verificação automática de token salvo
- Validação do token via rota `/me`
- Redirecionamento baseado no estado de autenticação
- Redirecionamento baseado no nível do usuário (Admin/User)

### ✅ Sistema de Logout
- Remoção do token do armazenamento local
- Redirecionamento para tela de login
- Disponível em todas as telas protegidas

### ✅ Controle de Acesso por Nível (RBAC)
- **Usuário comum (USER)**: Acesso à tela Home com funcionalidades básicas
- **Administrador (ADMIN)**: Acesso ao painel administrativo completo

## Telas Implementadas

### 1. Splash Screen
- Verificação inicial de autenticação
- Animação de carregamento
- Redirecionamento automático

### 2. Tela de Login
- Design responsivo e intuitivo
- Validação em tempo real
- Feedback visual de erros
- Informações de teste incluídas

### 3. Home do Usuário (USER)
- Visualização de informações pessoais
- Listagem de cursos disponíveis
- Criação de novos cursos
- Funcionalidade de logout

### 4. Painel Administrativo (ADMIN)
- **Dashboard**: Estatísticas e visão geral
- **Usuários**: Listagem e criação de usuários
- **Cursos**: Visualização de todos os cursos
- **Admin**: Dados administrativos exclusivos
- Sistema de abas para navegação

## Estrutura do Projeto

```
lib/
├── main.dart                 # Ponto de entrada da aplicação
├── models/                   # Modelos de dados
│   ├── user.dart
│   ├── auth_response.dart
│   ├── course.dart
│   └── api_response.dart
├── services/                 # Serviços de API e token
│   ├── api_service.dart
│   └── token_service.dart
├── providers/                # Gerenciamento de estado
│   └── auth_provider.dart
└── screens/                  # Telas da aplicação
    ├── splash_screen.dart
    ├── login_screen.dart
    ├── user_home_screen.dart
    └── admin_screen.dart
```

## API Endpoints Utilizados

- `POST /login` - Autenticação do usuário
- `GET /me` - Obter dados do usuário autenticado
- `GET /users` - Listar usuários (apenas ADMIN)
- `POST /users` - Criar usuário (apenas ADMIN)
- `GET /courses` - Listar cursos
- `POST /courses` - Criar curso
- `GET /admin` - Dados administrativos (apenas ADMIN)

## Tecnologias Utilizadas

- **Flutter**: Framework principal
- **Provider**: Gerenciamento de estado
- **HTTP**: Comunicação com API
- **SharedPreferences**: Armazenamento local do token
- **Material Design 3**: Interface do usuário

## Como Executar

### Pré-requisitos
- Flutter SDK instalado
- Dart SDK incluído no Flutter
- Dispositivo/emulador Android ou iOS

### Passos para execução

1. **Clone ou baixe o projeto**
   ```bash
   cd auth_app
   ```

2. **Instale as dependências**
   ```bash
   flutter pub get
   ```

3. **Execute o aplicativo**
   ```bash
   flutter run
   ```

## Dados para Teste

### Usuário de Teste
- **E-mail**: `teste1@email.com`
- **Senha**: `123456`

### Fluxos de Teste

1. **Login com sucesso**:
   - Usar credenciais acima
   - Verificar redirecionamento baseado no role

2. **Token inválido**:
   - Fechar e reabrir o app
   - Verificar se o token é validado na splash

3. **Logout**:
   - Fazer logout de qualquer tela protegida
   - Verificar redirecionamento para login

4. **Funcionalidades por role**:
   - **USER**: Visualizar/criar cursos
   - **ADMIN**: Gerenciar usuários e acessar dados administrativos

## Segurança Implementada

- ✅ Token JWT armazenado com segurança no SharedPreferences
- ✅ Validação automática do token na inicialização
- ✅ Headers de autorização em todas as requisições protegidas
- ✅ Controle de acesso baseado em roles (RBAC)
- ✅ Limpeza segura do token no logout
- ✅ Tratamento de erros de autenticação

## Características da Interface

- ✅ Design Material Design 3
- ✅ Interface responsiva
- ✅ Feedback visual para ações do usuário
- ✅ Tratamento de estados de carregamento
- ✅ Mensagens de erro e sucesso
- ✅ Navegação intuitiva com abas (Admin)

## Observações

- O aplicativo foi desenvolvido seguindo as melhores práticas do Flutter
- Código organizado e bem documentado
- Tratamento robusto de erros de rede
- Interface adaptável a diferentes tamanhos de tela
- Gerenciamento eficiente de estado com Provider