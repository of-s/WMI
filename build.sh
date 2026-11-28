#!/bin/sh
# Gera o index.html (GitHub Pages) a partir do wireframe.html (link do Claude),
# levando título, metas de prévia e ícones para dentro do <head>.
cd "$(dirname "$0")"
python3 - <<'PY'
s=open('wireframe.html',encoding='utf-8').read()
lines=s.split('\n'); head=[]; i=0
while i<len(lines) and lines[i].startswith(('<title','<meta','<link')):
    head.append(lines[i]); i+=1
body='\n'.join(lines[i:])
out=('<!doctype html><html lang="pt-BR"><head><meta charset="utf-8">'
 '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">\n'+'\n'.join(head)+
 '\n<style>*{box-sizing:border-box}html{-webkit-text-size-adjust:100%}body{margin:0;font:14px/1.5 system-ui,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>'
 '</head><body>\n'+body+'\n</body></html>\n')
open('index.html','w',encoding='utf-8').write(out)
PY
