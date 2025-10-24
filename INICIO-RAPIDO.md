# 🚀 Guia de Início Rápido

## ⚡ Começar em 3 passos

### 1️⃣ Certifique-se que o Docker está rodando

```bash
docker --version
docker-compose --version
```

### 2️⃣ Execute o script de inicialização

```bash
chmod +x start.sh
./start.sh
```

OU manualmente:

```bash
docker-compose up -d
```

### 3️⃣ Acesse a aplicação

Abra seu navegador em: **http://localhost:5173**

---

## 📋 Primeira Vez?

1. Clique em "Criar Conta"
2. Preencha email, senha e nome
3. Faça login
4. Crie sua primeira conta financeira

---

## 🛑 Parar a aplicação

```bash
docker-compose down
```

---

## 🔍 Ver logs

```bash
docker-compose logs -f
```

---

## 🗑️ Limpar tudo (apaga dados!)

```bash
docker-compose down -v
```

---

## 📊 Portas Utilizadas

- **5173** - Frontend (React)
- **3001** - Backend (API)
- **5432** - PostgreSQL

---

## ❓ Problemas Comuns

### Porta já em uso

```bash
# Linux/Mac
lsof -i :5173
lsof -i :3001
lsof -i :5432

# Windows
netstat -ano | findstr :5173
netstat -ano | findstr :3001
netstat -ano | findstr :5432
```

### Container não inicia

```bash
docker-compose logs backend
docker-compose logs frontend
docker-compose logs postgres
```

### Resetar banco de dados

```bash
docker-compose down -v
docker-compose up -d
```

---

## 📚 Documentação Completa

Veja `README.md` para informações detalhadas sobre:
- Arquitetura
- API Endpoints
- Desenvolvimento
- Migrações
- Segurança
- E muito mais!

---

**Pronto para começar!** 🎉
