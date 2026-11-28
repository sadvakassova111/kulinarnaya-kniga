#!/bin/sh
# Собирает версию для GitHub Pages: оборачивает index.html (страницу артефакта Claude)
# в полноценный HTML-документ. Результат: dist/index.html
set -e
cd "$(dirname "$0")"
mkdir -p dist
{
  printf '%s\n' '<!doctype html><html lang="ru"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><style>:root{padding-top:env(safe-area-inset-top);padding-bottom:env(safe-area-inset-bottom)}body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style></head><body>'
  cat index.html
  printf '\n%s\n' '</body></html>'
} > dist/index.html
echo "Готово: dist/index.html"
