# Plano — Casa Resiliente: uma tese para o Brasil

Versão 2, de 26/11/2026, depois da direção do Nei. A v1 (manual técnico + produtos para vender) foi substituída.

## O que é

**Não é um produto à venda. É uma tese de soluções e de negócio.** Nos EUA, o safe room também foi teoria antes de virar norma, indústria e casa comum (o FEMA publicou o primeiro guia em 1998; hoje há fábricas e normas). A tese mostra como isso seria no Brasil, com imagens fortes, como se já existisse, para provocar quem constrói, quem empreende e quem mora em área de risco.

Tom: **provocativo, mas possível de fazer.** Cada peça é apresentada como lançamento (foto de produto, vista explodida, corte técnico), sempre com o selo **CONCEITO**, e termina em "como alguém faria isso de verdade".

## Capa

Uma imagem que já conta a tese inteira. Três opções em teste (`capa/opcoes/`):

- **A — "A CASA CAIU. VOCÊ, NÃO."** Manhã depois do tornado, casa destruída e, no meio dos escombros, o cômodo de concreto intacto com a família saindo dele.
- **B — "O BUNKER JÁ CABE NA SUA CASA."** Casa em corte: tornado chegando, rua alagada e o closet de concreto em destaque no centro.
- **C — "A CAIXA QUE SEGURA SUA FAMÍLIA POR 72 HORAS."** Foto de lançamento da caixa em vista explodida, com tempestade na janela.

Recomendação: A na capa (dor + desejo numa cena só), B na abertura do bunker, C na abertura da caixa.

## Estrutura (guia longo, uma página, muitas imagens)

### 0. Abertura: o Brasil mudou
O que aconteceu (RS 2024, São Sebastião 2023, Petrópolis 2022, ciclones 2023, tornados no Sul), em fotos realistas e números com fonte. Frase-tese: "O melhor abrigo contra tornado pode ser uma armadilha na enchente."

### 1. Qual desastre mora perto de você
Mapa ilustrado do Brasil por risco (enchente, enxurrada, deslizamento, corrida de lama, vendaval/microexplosão, tornado, granizo, raio, ciclone, ressaca) + "descubra o seu em 5 passos" (mapa do SGB, histórico do município, Cemaden/INMET, 40199, olhar o terreno). Cada risco ganha um cartão com foto, **tempo de aviso** e "obra resolve? sim / em parte / não".

### 2. A escada de proteção (o método)
Não estar lá → sair a tempo → aguentar → voltar ao normal. Diagrama-chave da tese. Mostra por que o bunker serve contra vento e mata na enchente, e por que contra lama a resposta é o lugar.

### 3. LANÇAMENTO 1 — A Caixa
Página de lançamento de produto (conceito):
- Foto-herói, vista explodida e "o que vem dentro".
- 4 versões: **Mochila 24 h** (fuga), **Caixa Casa 72 h**, **Caixa Enchente** (colete, saco estanque, boia, apito), **Caixa Vendaval** (capacete, lona, cinta, luva).
- Ficha "como seria fabricada": quem monta, custo estimado de montagem × preço, assinatura que troca água e comida antes de vencer, quem compraria (família, condomínio, empresa, prefeitura, seguradora).

### 4. LANÇAMENTO 2 — O Bunker na sua casa
"Seu banheiro pode salvar sua família." Corte técnico ilustrado e passo a passo visual, como se fosse um manual de obra:
- Escolher o cômodo (centro da casa, térreo, fora de área de enchente).
- Fundação e ancoragem → paredes e laje de concreto armado → porta de aço que aguenta pancada → ventilação protegida → luz, rádio e água lá dentro.
- 3 versões: **cômodo de concreto** (casa nova ou reforma), **abrigo elevado** (onde enche: o mesmo cômodo no alto, com saída para resgate), **abrigo de quintal** (casa existente).
- "O que falta para existir no Brasil": porta testada, norma, engenheiro com ART. É a lacuna de negócio.

### 5. LANÇAMENTO 3 — O Cofre de Sobrevivência
A cápsula de aço que chega pronta de caminhão e é ancorada na garagem em um dia. Foto de produto, corte interno (bancos, água, rádio, luz, suspiro de ar), versões família (4) e condomínio (20), "vista no dia seguinte" (cofre de pé no meio do entulho). Junto: o **cofre da caixa-preta da casa**, pequeno, estanque e resistente ao fogo, para documentos, HD e remédios.

### 6. A casa que aguenta (reconstruir melhor)
Para quem vai reconstruir ou reformar, em antes × depois ilustrados:
- **Vento:** telhado amarrado até a fundação, quatro águas, beiral curto, porta de garagem reforçada.
- **Água:** casa elevada, piso e parede que molham sem estragar, tomadas e quadro no alto, válvula antirretorno.
- **Encosta:** drenagem primeiro, nunca cortar o barranco, e quando a resposta é mudar.
- Granizo e raio em um quadro cada.

### 7. A Central (alerta que te acorda)
Conceito da central ESP32 com bateria: sirene, voz e luz de madrugada, sensor de nível da água, alerta oficial. Diagrama + foto de produto. Limite honesto: não prevê tornado.

### 8. A tese de negócio
O mercado que ainda não existe no Brasil, em quadro visual: caixas, cômodo seguro integrado, cofre pré-fabricado, abrigo coletivo, amarração de telhado, barreiras, central de alerta, vistoria de risco, abrigo rural. Para cada um: quem compra, ticket estimado, o que falta (norma, ensaio, crédito, seguro). Linha do tempo "como os EUA fizeram" × "como o Brasil poderia fazer".

### 9. Fecho
"A casa pode cair. A sua família não precisa cair junto." CTA D20: pergunta de verdade + "grátis no https://linnoff88-dev.github.io/arckhe-casaresiliente, direto na internet". O kit 72 h completo aponta para o `caminho-seguro`.

## Imagens (o coração da tese)

- Fotos realistas pelo Codex image_gen (fenômeno sempre realista, nunca desenho), luz neutra: ~12 cenas de desastre e de "dia seguinte".
- Lançamentos: ~10 fotos de produto (caixa, cofre, central) com vista explodida.
- Cortes técnicos: ~8 desenhos estilo prancha de engenharia (bunker, abrigo elevado, telhado amarrado, casa elevada).
- Diagramas em SVG no próprio HTML: escada de proteção, mapa de riscos, tabela de tempo de aviso, mercado.
- Toda imagem de produto leva **CONCEITO** desenhado. O texto que a IA escreve é conferido antes de publicar. As versões EN/ES das imagens com texto saem por edição no Codex.

## Entrega

- Repositório `linnoff88-dev/casaresiliente`: tese em `guia/` (PT + `en/` + `es/`), imagens em `guia/assets/img/`, fontes e pesquisa em `pesquisa/`.
- Portal + post no Telegram (ARCKHÉ AI.IA ou o grupo que o Nei indicar).
- Vídeo (D21): explicavideo da tese com a capa A no quadro 0; depois shorts dos 3 lançamentos (caixa, bunker, cofre).

## Fases

| Fase | Entrega | Verificação |
|---|---|---|
| 1 | Capa escolhida (A/B/C) | Nei aprova |
| 2 | Pesquisa: números e fontes por risco, referências dos EUA, custos estimados | toda afirmação com fonte; estimativa marcada |
| 3 | Imagens em lote (~30) + contact sheet | Nei vê a folha antes de montar |
| 4 | Página PT completa | revisor independente |
| 5 | EN/ES + imagens com texto traduzido, push, portal, Telegram | página abre nos 3 idiomas |
| 6 | Vídeos | fluxo de vídeo habitual |

## Limites honestos (aparecem na página, sem tirar a força)

- Tudo marcado como CONCEITO; para construir de verdade é preciso engenheiro com ART.
- Nenhum sensor caseiro prevê tornado.
- Contra corrida de lama e enxurrada forte, a proteção é o lugar e a saída antecipada.
