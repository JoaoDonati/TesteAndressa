#!/bin/bash

OWNER="JoaoDonati"
VISIBILIDADE="public"   # pode ser: public, private ou internal
ARQUIVO="lista.txt"

# Verifica se o GH CLI está instalado
if ! command -v gh &> /dev/null
then
    echo "Erro: GitHub CLI 'gh' não encontrado. Instale-o: https://cli.github.com/"
    exit 1
fi

# Verifica se o arquivo existe
if [ ! -f "$ARQUIVO" ]; then
    echo "Erro: arquivo $ARQUIVO não encontrado!"
    exit 1
fi

# Loop pelos nomes
while IFS= read -r repo
do
    # Ignora linhas vazias
    if [ -z "$repo" ]; then
        continue
    fi

    echo "📦 Criando repositório: $OWNER/$repo"

    gh repo create "$OWNER/$repo" --"$VISIBILIDADE" --confirm

    if [ $? -eq 0 ]; then
        echo "✅ Repositório criado: $OWNER/$repo"
    else
        echo "❌ Erro ao criar: $OWNER/$repo"
    fi

    echo
done < "$ARQUIVO"
