# Casa Resiliente

[![Casa Resiliente: a casa caiu, você não](capa/capa.png)](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## O que é

As nossas casas não foram feitas para o clima que chegou. A Casa Resiliente é uma tese aberta e gratuita: um guia para você descobrir que tipo de desastre ameaça o lugar onde mora (enchente, enxurrada, deslizamento, corrida de lama, vendaval, microexplosão, tornado, granizo) e o que protege de verdade contra cada um. Ela também imagina como seriam no Brasil três soluções que já existem lá fora: uma caixa de sobrevivência, um cômodo-abrigo dentro de casa e um cofre de aço pré-fabricado. É para famílias, construtores e quem quer empreender. Não vendemos nada: as imagens de produto são conceitos, e obra de verdade pede engenheiro com ART.

## 📖 A tese

Página completa (PT/EN/ES): **https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/**

1. **O Brasil mudou:** RS 2024, Petrópolis 2022, litoral norte de SP 2023, tornado F4 no Paraná em 2025.
2. **A escada de proteção:** não estar lá → sair a tempo → aguentar → voltar ao normal.
3. **Qual desastre mora perto de você:** 9 riscos, o tempo de aviso de cada um e se uma obra resolve. Mais 5 passos (e um pedido para colar na IA) para descobrir o seu.
4. **Três lançamentos-conceito:** a Caixa (72 h), o Bunker na sua casa e o Cofre de Sobrevivência.
5. **A casa que aguenta:** telhado amarrado, casa elevada, encosta, granizo e raio.
6. **A tese de negócio:** o mercado que ainda não existe no Brasil.

## Descubra o seu risco com uma IA

Cole no ChatGPT, no Claude ou no Gemini, trocando o endereço:

```text
Quero descobrir o risco de desastre natural da minha casa. Endereço (ou bairro e cidade): [ESCREVA AQUI].
1. Pesquise se o município tem setorização de áreas de risco do Serviço Geológico do Brasil (SGB) e se o meu bairro aparece nela.
2. Veja o histórico de desastres do município (Atlas Digital de Desastres e o S2iD, o sistema federal de registro de desastres) e notícias de enchente, enxurrada, deslizamento, corrida de lama, vendaval, granizo e tornado.
3. Diga se a cidade é monitorada pelo Cemaden.
4. Me faça perguntas sobre o meu terreno (barranco, rio perto, fundo de vale, trincas, até onde a água já chegou).
5. Monte o meu perfil: os 1 a 3 riscos principais, o tempo de aviso de cada um e o que fazer, na ordem: não estar lá, sair a tempo, aguentar, voltar ao normal.
Cite a fonte de cada informação e diga quando não tiver certeza. Lembre que obra estrutural precisa de engenheiro.
```

## Limites

- Material educativo. Obra estrutural, arrimo e abrigo pedem engenheiro com ART.
- A Caixa, o Bunker, o Cofre e a Central são **conceitos**: as imagens foram geradas por IA e não representam produtos certificados.
- Nenhum sensor caseiro prevê tornado. Em emergência: Bombeiros 193, Defesa Civil 199, alertas pelo SMS 40199.
- A lista completa para montar a sua caixa hoje está no guia [Caminho Seguro](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/).

---

## Instalação técnica

Não há programa: o projeto é a página `guia/` (HTML estático, sem build) e o material de pesquisa.

| Pasta | O que tem |
|---|---|
| `guia/` | a tese em PT (`index.html`), EN (`en/`) e ES (`es/`); imagens em `guia/assets/` |
| `fontes/` | material de partida (fica só na máquina, fora do repositório) |
| `conteudo/imagens.json` | a cena de cada imagem da página |
| `scripts/gerar-imagens.sh` | gera as imagens que faltam pelo Codex `image_gen` (assinatura), 4 em paralelo |
| `scripts/capa-idiomas.sh` | versões EN/ES da capa, editando só o texto |
| `PLANO.md` | plano da tese (a análise do material de partida fica só na máquina) |

Ver localmente: `python3 -m http.server 8000` na raiz e abrir `http://localhost:8000/guia/`.

## O processo, do início ao fim

1. 🧠 Receber os PDFs de partida e guardar em `fontes/` (26/11/2026).
2. ⚙️ Extrair o texto: `pdftotext -layout <pdf> <txt>`.
3. 🧠 Analisar (`ANALISE.md`) e planejar a tese (`PLANO.md`).
4. ⚙️ Capas de teste: `capa/gerar-capas.sh`; o Nei escolhe (capa A, 26/11/2026).
5. 🤖 Pesquisa dos números com fonte (subagente de pesquisa); só entra o que foi confirmado.
6. ⚙️ Imagens: `scripts/gerar-imagens.sh` e `scripts/capa-idiomas.sh`.
7. 🧠 Página PT em `guia/index.html`.
8. 🤖 Tradução EN/ES pelo tradutor central `arckhe-traduz`.
9. 🤖 Revisor independente; correções.
10. 🧠 Commit + push (GitHub Pages via Actions), portal (`atualiza-portal`) e Telegram ARCKHÉ AI.TDS (`postar-telegram`).
11. 🧠 Vídeo da tese; o embed entra no `#video` nos 3 idiomas.

## Self-learning

Quando eu for corrigido ou errar, a lição vai em uma linha no topo do LESSONS.md.

## Lessons

(nenhuma ainda)
