#!/usr/bin/env bash
# Versões EN/ES da capa aprovada (capa/capa.png), editando só o texto pelo Codex image_gen.
set -u
cd "$(dirname "$0")/../capa"
edita() {
  lang="$1"; l1="$2"; l2="$3"; l3="$4"
  [ -s "capa-$lang.png" ] && { echo "[$lang] já existe"; return; }
  printf 'Use sua ferramenta de geração de imagem (image_gen) para EDITAR a imagem capa.png deste diretório (anexe-a como referência) e salve o resultado como capa-%s.png neste diretório. Mantenha a cena, a família, o abrigo, as cores, o enquadramento e o estilo IDÊNTICOS. Troque SÓ os textos: a linha pequena do alto vira "%s"; a manchete branca vira "%s"; a manchete amarela vira "%s". O texto INEMA.CLUB no canto continua igual. Grafia exata, mesma fonte, mesmo tamanho e posição. Não edite nenhum outro arquivo.' "$lang" "$l1" "$l2" "$l3" \
   | timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox --image=capa.png - >"capa-$lang.log" 2>&1
  [ -s "capa-$lang.png" ] && { rm -f "capa-$lang.log"; echo "[$lang] ok"; } || echo "[$lang] FALHOU"
}
edita en "RESILIENT HOME · A THESIS FOR BRAZIL" "THE HOUSE FELL." "YOU DIDN'T." &
edita es "CASA RESILIENTE · UNA TESIS PARA BRASIL" "LA CASA CAYÓ." "TÚ, NO." &
wait
