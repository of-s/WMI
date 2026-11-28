#!/bin/sh
# Gera o index.html (versão do GitHub Pages) a partir do wireframe.html (versão do link do Claude).
cd "$(dirname "$0")"
{ printf '<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><style>*{box-sizing:border-box}html{-webkit-text-size-adjust:100%%}body{margin:0;font:14px/1.5 system-ui,sans-serif}img{max-width:100%%}[hidden]{display:none!important}</style></head><body>\n'
  cat wireframe.html
  printf '\n</body></html>\n'; } > index.html
