#!/bin/bash

OWNER="JoaoDonati"
REPO="Aula04"        # coloque o nome do repositório
ARQUIVO_TOPICOS="lista.txt"

# Verifica se o GH CLI está instalado
if ! command -v gh &>/dev/null; then
    echo "Erro: GitHub CLI 'gh' não encontrado. Instale em https://cli.github.com/"
    exit 1
fi

# Verifica autenticação
if ! gh auth status &>/dev/null; then
    echo "Você não está autenticado. Execute: gh auth login"
    exit 1
fi

# Verifica se o arquivo existe
if [ ! -f "$ARQUIVO_TOPICOS" ]; then
    echo "Erro: arquivo $ARQUIVO_TOPICOS não encontrado!"
    exit 1
fi

# Lê tópicos do arquivo
mapfile -t TOPICOS < "$ARQUIVO_TOPICOS"

echo "🔧 Adicionando tópicos ao repositório $OWNER/$REPO ..."
echo "📄 Tópicos carregados: ${TOPICOS[*]}"

# Monta o comando dinamicamente
CMD=(gh repo edit "$OWNER/$REPO")

for topic in "${TOPICOS[@]}"; do
    # ignora linhas vazias
    if [ -n "$topic" ]; then
        CMD+=("--add-topic" "$topic")
    fi
done

# Executa
"${CMD[@]}"

if [ $? -eq 0 ]; then
    echo "✅ Tópicos adicionados com sucesso ao repositório $OWNER/$REPO"
else
    echo "❌ Falha ao adicionar tópicos ao repositório"
fi
