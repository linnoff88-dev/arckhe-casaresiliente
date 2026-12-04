# Resilient Home

[![Resilient Home: the house fell, you didn’t](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/)](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/en/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## What it is

Our homes weren’t built for the climate we now face. Casa Resiliente is an open, free thesis: a guide to help you discover what kinds of disaster threaten the place where you live (flooding, flash floods, landslides, mudflows, severe windstorms, microbursts, tornadoes, hail) and what truly protects against each one. It also imagines what three solutions that already exist elsewhere might look like in Brazil: an emergency supply box, a safe room inside the house, and a prefabricated steel vault. It’s for families, builders, and anyone who wants to start a business. We don’t sell anything: product images are concepts, and real construction requires an engineer with ART (Technical Responsibility Record).

## 📖 The thesis

Full page (PT/EN/ES): **https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/**

1. **Brazil has changed:** Rio Grande do Sul 2024, Petrópolis 2022, São Paulo’s north coast 2023, F4 tornado in Paraná in 2025.
2. **The protection ladder:** don’t be there → leave in time → endure → return to normal.
3. **Which disaster threatens your area:** 9 risks, each one’s warning time, and whether construction can help. Plus 5 steps (and a prompt to paste into AI) to find out what yours are.
4. **Three concept launches:** The Box (72 h), the Bunker in your home, and the Survival Vault.
5. **A home that can withstand it:** tied-down roof, elevated home, hillside, hail, and lightning.
6. **The business thesis:** the market that doesn’t yet exist in Brazil.

## Discover your risk with AI

Paste this into ChatGPT, Claude, or Gemini, replacing the address:

```text
I want to find out what natural disaster risks affect my home. Address (or neighborhood and city): [WRITE HERE].
1. Research whether the municipality has risk area zoning from the Geological Survey of Brazil (SGB, the country’s geological survey) and whether my neighborhood appears on it.
2. Check the municipality’s disaster history (Digital Atlas of Disasters / S2iD, Brazil’s Integrated Disaster Information System) and news about flooding, flash floods, landslides, mudflows, severe windstorms, hail, and tornadoes.
3. Tell me whether the city is monitored by Cemaden (Brazil’s National Center for Monitoring and Early Warning of Natural Disasters).
4. Ask me questions about my property (steep slope, nearby river, valley floor, cracks, how high the water has reached).
5. Build my risk profile: the 1 to 3 main risks, each one’s warning time, and what to do, in this order: don’t be there, leave in time, endure, return to normal.
Cite the source for each piece of information and say when you’re uncertain. Remember that structural work requires an engineer.
```

## Limits

- Educational material. Structural work, retaining walls, and shelters require an engineer with ART (Technical Responsibility Record).
- The Box, the Bunker, the Vault, and the Central are **concepts**: the images were AI-generated and do not represent certified products.
- No home sensor can predict a tornado. In an emergency: Fire Department 193, Civil Defense 199, alerts by SMS to 40199.
- The full list for assembling your box today is in the [Safe Path](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/) guide.

---

## Technical setup

There is no software to install: the project consists of the `guia/` page (static HTML, no build) and the research material.

| Folder | Contents |
|---|---|
| `guia/` | the thesis in PT (`index.html`), EN (`en/`), and ES (`es/`); images in `guia/assets/` |
| `fontes/` | source material (kept locally, not in the repository) |
| `conteudo/imagens.json` | the scene for each page image |
| `scripts/gerar-imagens.sh` | generates missing images with Codex `image_gen` (subscription), 4 in parallel |
| `scripts/capa-idiomas.sh` | EN/ES versions of the cover, editing only the text |
| `PLANO.md` | thesis plan (the analysis of the source material stays local) |

View locally: run `python3 -m http.server 8000` from the root and open `http://localhost:8000/guia/`.

## The process, start to finish

1. 🧠 Receive the source PDFs and save them in `fontes/` (11/26/2026).
2. ⚙️ Extract the text: `pdftotext -layout <pdf> <txt>`.
3. 🧠 Analyze (`ANALISE.md`) and plan the thesis (`PLANO.md`).
4. ⚙️ Test covers: `capa/gerar-capas.sh`; Nei chooses one (cover A, 11/26/2026).
5. 🤖 Research figures and sources (research subagent); include only what has been confirmed.
6. ⚙️ Images: `scripts/gerar-imagens.sh` and `scripts/capa-idiomas.sh`.
7. 🧠 PT page in `guia/index.html`.
8. 🤖 EN/ES translation using the central translator `arckhe-traduz`.
9. 🤖 Independent review; corrections.
10. 🧠 Commit + push (GitHub Pages via Actions), portal (`atualiza-portal`), and ARCKHÉ AI.TDS Telegram (`postar-telegram`).
11. 🧠 Thesis video; embed goes in `#video` in all 3 languages.

## Self-learning

When I’m corrected or make a mistake, the lesson goes in one line at the top of LESSONS.md.

## Lessons

(none yet)