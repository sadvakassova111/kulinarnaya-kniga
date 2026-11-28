#!/bin/sh
# Собирает версию для GitHub Pages: оборачивает src/index.html (страницу артефакта Claude)
# в полноценный HTML-документ и кладёт его в корень проекта как index.html.
set -e
cd "$(dirname "$0")"
{
  printf '%s\n' '<!doctype html><html lang="ru"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><style>:root{padding-top:env(safe-area-inset-top);padding-bottom:env(safe-area-inset-bottom)}body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style></head><body>'
  cat src/index.html
  printf '\n%s\n' '</body></html>'
} > index.html
echo "Готово: index.html"
