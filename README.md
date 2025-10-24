# 💰 Sistema de Gestão Financeira Pessoal

Sistema completo de gestão financeira pessoal desacoplado do Lovable e Supabase, rodando localmente com Docker.

## 🏗️ Arquitetura

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│                 │     │                 │     │                 │
│   Frontend      │────▶│    Backend      │────▶│   PostgreSQL    │
│   React + Vite  │     │   Node.js API   │     │   Database      │
│   Port: 5173    │     │   Port: 3001    │     │   Port: 5432    │
│                 │     │                 │     │                 │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

## 📦 Estrutura do Projeto

```
.
├── docker-compose.yml          # Orquestração dos containers
├── frontend/                   # Aplicação React
│   ├── Dockerfile
│   ├── src/
│   │   ├── App.tsx
│   │   ├── main.tsx
│   │   ├── lib/
│   │   │   └── api.ts         # Cliente API + Serviços
│   │   └── pages/
│   │       ├── Login.tsx
│   │       └── Dashboard.tsx
│   └── package.json
├── backend/                    # API Node.js
│   ├── Dockerfile
│   ├── src/
│   │   ├── server.js
│   │   ├── config/
│   │   │   └── database.js    # Conexão PostgreSQL
│   │   └── routes/
│   │       ├── auth.js        # Autenticação JWT
│   │       ├── accounts.js    # Contas bancárias
│   │       ├── categories.js
│   │       ├── transactions.js
│   │       ├── budgets.js
│   │       ├── goals.js
│   │       ├── investments.js
│   │       └── reports.js
│   ├── migrations/
│   │   └── 001_initial_schema.sql
│   └── package.json
└── README.md
```

## 🚀 Como Rodar

### Pré-requisitos

- Docker Desktop instalado
- Docker Compose (geralmente vem com Docker Desktop)
- Portas 5173, 3001 e 5432 livres

### Passo a Passo

1. **Clone ou extraia o projeto**
   ```bash
   cd /caminho/para/o/projeto
   ```

2. **Suba os containers**
   ```bash
   docker-compose up -d
   ```

   Isso irá:
   - Criar e iniciar o banco PostgreSQL
   - Rodar as migrações automaticamente
   - Iniciar o backend na porta 3001
   - Iniciar o frontend na porta 5173

3. **Acompanhe os logs (opcional)**
   ```bash
   docker-compose logs -f
   ```

4. **Acesse a aplicação**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:3001
   - PostgreSQL: localhost:5432

### Criar Primeira Conta

1. Acesse http://localhost:5173
2. Clique em "Criar Conta"
3. Preencha email, senha e nome completo
4. Faça login

## 🛠️ Comandos Úteis

### Parar todos os containers
```bash
docker-compose down
```

### Parar e remover volumes (apaga dados!)
```bash
docker-compose down -v
```

### Reconstruir imagens
```bash
docker-compose build
```

### Ver logs de um serviço específico
```bash
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f postgres
```

### Executar comandos dentro de um container
```bash
# Acessar shell do backend
docker-compose exec backend sh

# Acessar PostgreSQL
docker-compose exec postgres psql -U postgres -d financeiro
```

## 📊 Banco de Dados

### Schema Principal

- **users** - Usuários do sistema
- **user_preferences** - Preferências de usuário
- **subscriptions** - Planos de assinatura
- **accounts** - Contas bancárias/financeiras
- **account_members** - Membros com acesso às contas
- **categories** - Categorias de transações (hierárquicas)
- **transactions** - Lançamentos financeiros
- **budgets** - Orçamentos
- **goals** - Metas financeiras
- **investment_assets** - Investimentos
- **notifications** - Notificações do sistema

### Acessar o banco direto
```bash
docker-compose exec postgres psql -U postgres -d financeiro
```

Comandos úteis no psql:
```sql
\dt                    -- Listar tabelas
\d users              -- Descrever tabela users
SELECT * FROM users;  -- Ver usuários
```

## 🔧 Desenvolvimento

### Modificar Frontend

Os arquivos estão em `./frontend/src/`. O hot-reload está habilitado, então mudanças aparecem automaticamente.

```bash
# Edite os arquivos e veja as mudanças em tempo real
nano frontend/src/pages/Dashboard.tsx
```

### Modificar Backend

Os arquivos estão em `./backend/src/`. O nodemon reinicia automaticamente.

```bash
# Edite as rotas
nano backend/src/routes/accounts.js
```

### Adicionar Nova Migração

1. Crie arquivo em `backend/migrations/`:
   ```bash
   nano backend/migrations/002_add_new_feature.sql
   ```

2. Reinicie o container postgres:
   ```bash
   docker-compose restart postgres
   ```

## 🔐 Segurança

### JWT Secret

**IMPORTANTE**: Altere o JWT_SECRET em produção!

No arquivo `backend/.env`:
```bash
JWT_SECRET=seu-secret-super-aleatorio-e-seguro-aqui
```

Gerar um secret seguro:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### Senhas

As senhas são hashadas com bcrypt antes de serem salvas no banco.

## 🌐 Variáveis de Ambiente

### Frontend (`frontend/.env`)
```env
VITE_API_URL=http://localhost:3001
```

### Backend (`backend/.env`)
```env
NODE_ENV=development
PORT=3001
DATABASE_URL=postgresql://postgres:postgres123@postgres:5432/financeiro
JWT_SECRET=seu-jwt-secret-aqui
CORS_ORIGIN=http://localhost:5173
```

## 🔄 Migração de Dados do Supabase

Para migrar seus dados existentes do Supabase:

1. **Exportar do Supabase**:
   - Acesse o dashboard do Supabase
   - Database → Backups
   - Download SQL dump

2. **Importar no PostgreSQL local**:
   ```bash
   docker-compose exec -T postgres psql -U postgres -d financeiro < backup.sql
   ```

## 📝 API Endpoints

### Autenticação
- `POST /api/auth/register` - Criar conta
- `POST /api/auth/login` - Login
- `GET /api/auth/me` - Perfil do usuário

### Contas
- `GET /api/accounts` - Listar contas
- `POST /api/accounts` - Criar conta
- `GET /api/accounts/:id` - Detalhes da conta
- `PUT /api/accounts/:id` - Atualizar conta
- `DELETE /api/accounts/:id` - Deletar conta

### Outras Rotas
- `/api/categories` - Categorias
- `/api/transactions` - Transações
- `/api/budgets` - Orçamentos
- `/api/goals` - Metas
- `/api/investments` - Investimentos
- `/api/reports` - Relatórios

## 🐛 Troubleshooting

### Porta já em uso
```bash
# Verificar processos usando a porta
lsof -i :5173
lsof -i :3001
lsof -i :5432

# Matar processo
kill -9 <PID>
```

### Container não inicia
```bash
# Ver logs de erro
docker-compose logs backend
docker-compose logs frontend
docker-compose logs postgres

# Reconstruir container específico
docker-compose up -d --build backend
```

### Banco não conecta
```bash
# Verificar se postgres está rodando
docker-compose ps

# Verificar saúde do container
docker-compose exec postgres pg_isready -U postgres
```

### Frontend não carrega
```bash
# Limpar cache do navegador
# Verificar se backend está respondendo
curl http://localhost:3001/health
```

## 📚 Próximos Passos

1. **Implementar rotas faltantes** (categories, transactions, etc)
2. **Adicionar autenticação social** (Google, GitHub)
3. **Implementar upload de arquivos**
4. **Adicionar testes automatizados**
5. **Configurar CI/CD**
6. **Adicionar monitoramento** (Grafana, Prometheus)
7. **Implementar backup automatizado**

## 🤝 Contribuindo

1. Crie uma branch: `git checkout -b feature/nova-funcionalidade`
2. Faça commit: `git commit -am 'Adiciona nova funcionalidade'`
3. Push: `git push origin feature/nova-funcionalidade`
4. Abra um Pull Request

## 📄 Licença

Este projeto é de código aberto e está disponível sob a licença MIT.

## 📞 Suporte

Para dúvidas ou problemas:
- Abra uma issue no GitHub
- Consulte a documentação das tecnologias:
  - [React](https://react.dev/)
  - [Express](https://expressjs.com/)
  - [PostgreSQL](https://www.postgresql.org/docs/)
  - [Docker](https://docs.docker.com/)

---

**Desenvolvido com ❤️ para comunidade**
