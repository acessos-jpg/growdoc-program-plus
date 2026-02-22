#!/bin/bash

# Script de deploy para Cloudflare Pages
# Program Plus - GrowDoc

echo "🚀 Iniciando deploy do Program Plus..."

# Verifica se o wrangler está instalado
if ! command -v wrangler &> /dev/null; then
    echo "📦 Instalando Wrangler CLI..."
    npm install -g wrangler
fi

# Faz login no Cloudflare (abre navegador)
echo "🔐 Faça login no Cloudflare..."
wrangler login

# Deploy da pasta out/
echo "📤 Fazendo deploy..."
wrangler pages deploy out/ --project-name="growdoc-program-plus" --branch="main"

echo "✅ Deploy concluído!"
echo ""
echo "🌐 Configure o domínio personalizado no dashboard do Cloudflare:"
echo "   https://dash.cloudflare.com"
echo ""
echo "   Domínio sugerido: programplus.growdoc.com.br"
