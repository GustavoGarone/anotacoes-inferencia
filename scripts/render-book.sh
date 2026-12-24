#!/usr/bin/env bash

set -euo pipefail

# Permite chamar o script de qualquer diretório.
cd "$(dirname "${BASH_SOURCE[0]}")/.."

julia --threads auto --project=. -e '
  using Pkg
  Pkg.instantiate()
  Pkg.build("RCall")
'

bash scripts/flatten-book.sh
(cd _build && quarto render "$@")

# Os links "Editar" e "Ver código" devem apontar para as pastas reais.
for capitulo in livro/[!_]*/*.qmd; do
  nome=$(basename "$capitulo")
  echo "s#/livro/${nome//./\\.}#/$capitulo#g"
done > _build/links-github.sed
find _build/_book -name '*.html' -exec sed -i -f _build/links-github.sed {} +
