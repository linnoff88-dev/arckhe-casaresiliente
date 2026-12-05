#!/usr/bin/env bash
# 3 opções de capa pelo Codex image_gen (assinatura). Uso: capa/gerar-capas.sh
set -u
cd "$(dirname "$0")/opcoes"
ESTILO="Fotografia cinematográfica realista, luz neutra (sem amarelado), céu de tempestade dramático, Sul do Brasil (casa de alvenaria brasileira, telha cerâmica). Proporção 16:9 horizontal. Texto desenhado DENTRO da imagem, em português do Brasil, grafia exata, fonte sans geométrica extra-bold branca, um destaque em amarelo #FACC15. No canto inferior direito o texto pequeno ARCKHÉ.CLUB. Sem logos de marcas, sem neon, sem fonte de jogo. Fenômeno natural realista, nunca desenho cartoon."
declare -A CENA
CENA[a]="Manhã depois de um tornado. Uma casa brasileira destruída: telhado arrancado, paredes caídas, entulho, árvores quebradas. No meio dos escombros, intacto, um cômodo de concreto cinza com porta de aço aberta, e uma família (pai, mãe, duas crianças, um cachorro) saindo dele sã e salva, olhando em volta. A nuvem da tempestade ainda se afasta ao fundo. Manchete no alto à esquerda, em duas linhas: 'A CASA CAIU.' (branco) e 'VOCÊ, NÃO.' (amarelo). Linha pequena acima: 'CASA RESILIENTE · UMA TESE PARA O BRASIL'."
CENA[b]="Ilustração em corte (cutaway) de uma casa brasileira de um andar, metade realista metade desenho técnico de engenharia com linhas brancas finas e cotas: lá fora um tornado realista se aproxima e a rua está alagada; no centro da casa, um closet/banheiro de concreto armado com porta de aço destacado em amarelo, a família abrigada dentro, setas mostrando a ancoragem na fundação e a amarração do telhado. Manchete no alto: 'O BUNKER' (branco) 'JÁ CABE NA SUA CASA.' (amarelo). Linha pequena: 'CASA RESILIENTE · COMO SERIA'."
CENA[c]="Foto de lançamento de produto, estúdio escuro, luz de recorte: uma caixa robusta preta fosca com faixa amarela, tampa aberta, sobre um pedestal molhado; em volta, flutuando em vista explodida, os itens organizados: galões de água, rádio de manivela, lanterna, capacete, colete salva-vidas, kit de primeiros socorros, power bank, saco estanque de documentos. Atrás, uma janela grande com tempestade e raio lá fora. Manchete: 'A CAIXA QUE SEGURA' (branco) 'SUA FAMÍLIA POR 72 HORAS.' (amarelo). Linha pequena: 'CONCEITO · CASA RESILIENTE'."
gera() {
  id="$1"
  [ -s "capa-$id.png" ] && { echo "[$id] já existe"; return; }
  printf 'Use sua ferramenta de geração de imagem (image_gen) para criar UMA imagem horizontal 16:9 e salve o PNG como capa-%s.png neste diretório. Não edite nenhum outro arquivo.\n\nCena: %s\n\nEstilo: %s' "$id" "$2" "$ESTILO" \
   | timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox - >"capa-$id.log" 2>&1
  [ -s "capa-$id.png" ] && echo "[$id] ok" || echo "[$id] FALHOU (ver capa-$id.log)"
}
for id in a b c; do gera "$id" "${CENA[$id]}" & done; wait
