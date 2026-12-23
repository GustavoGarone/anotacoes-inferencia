# Como contribuir

Contribuições de conteúdo, correções e melhorias de infraestrutura são
bem-vindas. Antes de começar uma alteração grande, abra uma issue para alinhar
o escopo.

## Preparação

1. Entre no ambiente com `nix develop` ou habilite o direnv com `direnv allow`.
2. Instancie as dependências Julia:

   ```bash
   julia --threads auto --project=. -e 'using Pkg; Pkg.instantiate(); Pkg.build("RCall")'
   ```

3. Dentro de `livro/`, use `quarto preview --to html` durante a edição.

## Convenções editoriais

- Coloque cada capítulo `.qmd` na pasta da sua parte (`livro/introducao/` ou
  `livro/inferencia/`) e registre sua ordem em `livro/_quarto.yml`.
- Não repita nomes de arquivo entre as pastas: a URL publicada usa só o nome.
- Em links para capítulos da outra parte, use o caminho relativo, como
  `../introducao/emv.qmd`.
- Use nomes de arquivo descritivos, em minúsculas e separados por hífen.
- Use identificadores semânticos com os prefixos do Quarto, como `sec-`,
  `fig-`, `tbl-` e `eq-`, e referências no formato `@sec-identificador`.
- Coloque imagens editoriais em `livro/assets/images/`, referências
  bibliográficas em `livro/bibliography/` e estilos em `livro/styles/`.
- Adicione dependências Julia a `Project.toml` e `Manifest.toml`. Dependências
  de R e Python são definidas pelo ambiente em `flake.nix`.
- Não inclua `_build/`, `_book/`, `.quarto/`, `*_files/`, caches ou arquivos auxiliares do
  LaTeX no commit.

Renomear um capítulo também altera sua URL publicada. Quando isso for realmente
necessário, atualize todas as referências internas e planeje um redirecionamento
para o endereço anterior.

## Verificação

Antes de abrir um pull request, gere pelo menos o HTML:

```bash
bash scripts/render-book.sh --to html
```

Para mudanças em LaTeX, figuras ou configuração global, execute também o render
completo:

```bash
bash scripts/render-book.sh
```

Confira `git status` para garantir que nenhum resultado gerado foi incluído. O
workflow de pull requests repete o render completo no ambiente Nix.
