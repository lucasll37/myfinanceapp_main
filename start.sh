#!/bin/bash

echo "🚀 Iniciando Sistema de Gestão Financeira..."
echo ""

# Verificar se Docker está rodando
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker não está rodando. Por favor, inicie o Docker Desktop."
    exit 1
fi

echo "✅ Docker está rodando"
echo ""

# Verificar se as portas estão livres
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
        echo "⚠️  Porta $1 está em uso. Por favor, libere a porta."
        return 1
    fi
    return 0
}

echo "📡 Verificando portas..."
check_port 5173 || exit 1
check_port 3001 || exit 1
check_port 5432 || exit 1
echo "✅ Todas as portas estão livres"
echo ""

# Parar containers existentes
echo "🛑 Parando containers existentes (se houver)..."
docker-compose down 2>/dev/null
echo ""

# Construir e iniciar
echo "🔨 Construindo e iniciando containers..."
docker-compose up -d --build

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Sistema iniciado com sucesso!"
    echo ""
    echo "📱 Acesse:"
    echo "   Frontend: http://localhost:5173"
    echo "   Backend:  http://localhost:3001"
    echo "   Banco:    localhost:5432"
    echo ""
    echo "📋 Comandos úteis:"
    echo "   Ver logs:     docker-compose logs -f"
    echo "   Parar tudo:   docker-compose down"
    echo "   Reiniciar:    docker-compose restart"
    echo ""
    echo "🔍 Aguardando containers ficarem prontos..."
    sleep 5
    
    echo ""
    echo "🎉 Pronto! Acesse http://localhost:5173 no navegador"
else
    echo ""
    echo "❌ Erro ao iniciar. Verifique os logs com: docker-compose logs"
    exit 1
fi
