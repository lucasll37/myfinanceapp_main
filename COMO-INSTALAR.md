# 📥 Como Baixar e Instalar o Projeto

## 🎯 Passo a Passo Completo

### 1. Baixar o Projeto

**Baixe o arquivo ZIP:**
👉 [projeto-financeiro.zip](computer:///mnt/user-data/outputs/projeto-financeiro.zip)

### 2. Extrair o Arquivo

**No Windows:**
- Clique com botão direito no arquivo ZIP
- Selecione "Extrair tudo..."
- Escolha um local (ex: `C:\projetos\financeiro`)

**No Mac/Linux:**
```bash
unzip projeto-financeiro.zip -d ~/projetos/financeiro
cd ~/projetos/financeiro
```

### 3. Verificar Pré-requisitos

Certifique-se que você tem instalado:

✅ **Docker Desktop** 
- Windows/Mac: https://www.docker.com/products/docker-desktop
- Linux: https://docs.docker.com/engine/install/

Verificar instalação:
```bash
docker --version
docker-compose --version
```

### 4. Iniciar o Projeto

**Opção A - Usando o script (Linux/Mac):**
```bash
chmod +x start.sh
./start.sh
```

**Opção B - Manual (Todos os sistemas):**
```bash
docker-compose up -d
```

### 5. Aguardar Inicialização

Os containers levam cerca de 30-60 segundos para iniciar completamente.

Acompanhe o progresso:
```bash
docker-compose logs -f
```

Pressione `Ctrl+C` para sair dos logs.

### 6. Acessar a Aplicação

Abra seu navegador em:
👉 **http://localhost:5173**

### 7. Criar Primeira Conta

1. Clique em **"Criar Conta"**
2. Preencha:
   - Email: seu@email.com
   - Senha: mínimo 6 caracteres
   - Nome completo
3. Clique em **"Criar Conta"**
4. Você será automaticamente logado

### 8. Começar a Usar

Agora você pode:
- ✅ Criar contas bancárias
- ✅ Adicionar transações (em desenvolvimento)
- ✅ Categorizar gastos (em desenvolvimento)
- ✅ Definir orçamentos (em desenvolvimento)
- ✅ Acompanhar metas (em desenvolvimento)

---

## 🛑 Parar a Aplicação

```bash
docker-compose down
```

---

## 🔄 Reiniciar

```bash
docker-compose restart
```

---

## 🗑️ Limpar Tudo (Remove dados!)

```bash
docker-compose down -v
```

---

## 📊 Verificar Status

```bash
docker-compose ps
```

Você deve ver 3 containers rodando:
- ✅ financeiro-frontend (porta 5173)
- ✅ financeiro-backend (porta 3001)
- ✅ financeiro-db (porta 5432)

---

## ❓ Problemas?

### Porta já em uso

Se aparecer erro de porta em uso:

**Windows:**
```cmd
netstat -ano | findstr :5173
netstat -ano | findstr :3001
netstat -ano | findstr :5432
```

**Linux/Mac:**
```bash
lsof -i :5173
lsof -i :3001
lsof -i :5432
```

### Container não inicia

Ver logs de erro:
```bash
docker-compose logs backend
docker-compose logs frontend
docker-compose logs postgres
```

### Banco não conecta

Espere mais tempo ou reinicie:
```bash
docker-compose restart postgres
docker-compose restart backend
```

---

## 📚 Documentação Completa

Após extrair o ZIP, veja:
- `README.md` - Documentação completa
- `INICIO-RAPIDO.md` - Guia rápido
- `backend/` - Código do backend
- `frontend/` - Código do frontend

---

## 🎉 Pronto!

Seu sistema de gestão financeira está rodando localmente e 100% desacoplado do Lovable/Supabase!

**Próximos passos sugeridos:**
1. Explore a interface
2. Crie algumas contas
3. Leia o README.md para entender a arquitetura
4. Comece a desenvolver novas funcionalidades

**Feliz desenvolvimento!** 🚀
