#!/usr/bin/env bash
# Publica uma nova versão do app Diretor no GitHub Pages.
# Uso:  bash publicar.sh "o que mudou"
# Antes: aumentar VERSAO no index.html.
set -e
cd "$(dirname "$0")"
MSG="${1:-atualização}"
V=$(grep -o 'const VERSAO="[^"]*"' index.html | cut -d'"' -f2)
git add -A
git commit -qm "v$V - $MSG" || echo "(nada para publicar)"
gh auth setup-git  # o caminho do gh muda quando o Hermes atualiza
git push -q
echo "Publicado v$V -> https://tiaguinhooluz.github.io/diretor/ (1-2 min para aparecer)"
