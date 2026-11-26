#!/usr/bin/env bash
# Gera as imagens da tese pelo Codex (image_gen, assinatura), a partir de conteudo/imagens.json.
# Uso: scripts/gerar-imagens.sh [id ...]   (sem argumento = todas que faltam). 4 em paralelo.
set -u
cd "$(dirname "$0")/.."
RAIZ="$PWD"
mkdir -p guia/assets/img
IDS=("$@")
[ ${#IDS[@]} -eq 0 ] && mapfile -t IDS < <(python3 -c "import json;print('\n'.join(json.load(open('conteudo/imagens.json'))['cenas']))")
gera() {
  id="$1"; cd "$RAIZ"
  jpg="guia/assets/img/$id.jpg"; png="guia/assets/img/$id.png"; log="guia/assets/img/$id.log"
  [ -s "$jpg" ] && { echo "[$id] já existe"; return 0; }
  prompt=$(python3 - "$id" <<'PY'
import json,sys
d=json.load(open('conteudo/imagens.json')); c=d['cenas'][sys.argv[1]]
est={'foto':d['estilo'],'produto':d['estilo_produto'],'corte':d['estilo_corte']}[c['tipo']]
orient='horizontal 16:9' if c['formato']=='16:9' else 'horizontal 3:2'
print(f"Use sua ferramenta de geração de imagem (image_gen) para criar UMA imagem {orient} e salve o PNG em guia/assets/img/{sys.argv[1]}.png dentro deste diretório. Não edite nenhum outro arquivo.\n\nCena: {c['cena']}\n\nEstilo: {est}")
PY
)
  rm -f "$png"
  printf '%s' "$prompt" | timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox - >"$log" 2>&1
  if [ -s "$png" ]; then
    ffmpeg -y -loglevel error -i "$png" -vf scale=1200:-2 -q:v 4 "$jpg" && rm -f "$png" "$log"
    echo "[$id] ok"
  else
    echo "[$id] FALHOU (ver $log)"
  fi
}
export -f gera; export RAIZ
printf '%s\n' "${IDS[@]}" | xargs -P 4 -I{} bash -c 'gera {}'
