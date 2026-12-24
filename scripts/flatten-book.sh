#!/usr/bin/env bash

# Monta em _build/ uma cópia de livro/ com todos os capítulos no mesmo nível.
# O Quarto reproduz as subpastas nas URLs; renderizar a cópia plana mantém os
# endereços publicados (/emv.html em vez de /introducao/emv.html).

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

duplicados=$(find livro -name '*.qmd' -not -path '*/_*' -printf '%f\n' | sort | uniq -d)
if [[ -n "$duplicados" ]]; then
  echo "Capítulos com nomes repetidos gerariam a mesma URL:" >&2
  echo "$duplicados" >&2
  exit 1
fi

# Remove as fontes e a saída anteriores, mas preserva os caches do Quarto.
mkdir -p _build
rm -rf _build/{_book,_extensions,assets,bibliography,styles}
rm -f _build/*.qmd

cp -Rp livro/{_quarto.yml,_extensions,assets,bibliography,styles} _build/
for arquivo in _environment _metadata.yml; do
  if [[ -f "livro/$arquivo" ]]; then
    cp -p "livro/$arquivo" _build/
  fi
done

find livro -name '*.qmd' -not -path '*/_*' -exec cp -p {} _build/ \;

# Retira as pastas dos links entre capítulos e da lista em _quarto.yml.
for pasta in livro/[!_]*/; do
  pasta=$(basename "$pasta")
  sed -i -E "s#\]\((\.\./)?$pasta/([^/()]+\.qmd)#](\2#g; s#\]\(\.\./(index|references)\.qmd#](\1.qmd#g" _build/*.qmd
  sed -i -E "s#^( *- )$pasta/([^/]+\.qmd)\$#\1\2#" _build/_quarto.yml
done

if grep -nE '^ *- .*/[^/]+\.qmd$' _build/_quarto.yml ||
  grep -nE '\]\([^):]*/[^/():]+\.qmd' _build/*.qmd; then
  echo "Restaram caminhos com pasta na cópia plana (acima)." >&2
  exit 1
fi
