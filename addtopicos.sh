#!/bin/bash

OWNER="JoaoDonati"
REPO="TesteAndressa"

# Lista de tópicos (adicione quantos quiser)
TOPICOS=("python" "automacao" "scripts" "template" "devops")

# Verifica se o GH CLI está instalado
if ! command -v gh &> /dev/null
then
    echo "Erro: GitHub CLI 'gh' não encontrado. Instale: https://cli.github.com/"
    exit 1
fi

# Verifica se você está logado
if ! gh auth status &>/dev/null
then
    echo "Erro: você não está autenticado no GitHub CLI."
    echo "Execute: gh auth login"
    exit 1
fi

# Monta o comando
CMD=(gh repo edit "$OWNER/$REPO")

for topic in "${TOPICOS[@]}"; do
    CMD+=("--add-topic" "$topic")
done

echo "🔧 Adicionando tópicos ao repositório $OWNER/$REPO..."
"${CMD[@]}"

if [ $? -eq 0 ]; then
    echo "✅ Tópicos adicionados com sucesso!"
else
    echo "❌ Erro ao adicionar tópicos."
fi