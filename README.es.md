# Casa Resiliente

[![Casa Resiliente: la casa se cayó, tú no](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/)](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/es/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## Qué es

Nuestras casas no fueron construidas para el clima que llegó. Casa Resiliente es una tesis abierta y gratuita: una guía para que descubras qué tipo de desastre amenaza el lugar donde vives (inundación, crecida repentina, deslizamiento, flujo de lodo, vendaval, microrráfaga, tornado, granizo) y qué protege de verdad contra cada uno. También imagina cómo serían en Brasil tres soluciones que ya existen en otros países: una caja de supervivencia, una habitación-refugio dentro de la casa y una caja fuerte de acero prefabricada. Está dirigida a familias, constructores y personas que quieren emprender. No vendemos nada: las imágenes de productos son conceptos, y una obra real requiere un ingeniero con ART (Anotación de Responsabilidad Técnica).

## 📖 La tesis

Página completa (PT/EN/ES): **https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/**

1. **Brasil cambió:** RS 2024, Petrópolis 2022, litoral norte de SP 2023, tornado F4 en Paraná en 2025.
2. **La escala de protección:** no estar allí → salir a tiempo → resistir → volver a la normalidad.
3. **Qué desastre puede ocurrir cerca de ti:** 9 riesgos, el tiempo de aviso de cada uno y si una obra puede resolverlo. Además, 5 pasos (y un pedido para pegar en la IA) para descubrir el tuyo.
4. **Tres lanzamientos conceptuales:** la Caja (72 h), el Búnker en tu casa y la Caja Fuerte de Supervivencia.
5. **La casa que resiste:** techo anclado, casa elevada, ladera, granizo y rayos.
6. **La tesis de negocio:** el mercado que todavía no existe en Brasil.

## Descubre tu riesgo con una IA

Pega esto en ChatGPT, Claude o Gemini y cambia la dirección:

```text
Quiero descubrir el riesgo de desastre natural de mi casa. Dirección (o barrio y ciudad): [ESCRIBE AQUÍ].
1. Investiga si el municipio tiene una zonificación de áreas de riesgo del Servicio Geológico de Brasil (SGB, Servicio Geológico de Brasil) y si mi barrio aparece en ella.
2. Revisa el historial de desastres del municipio (Atlas Digital de Desastres / S2iD, Sistema Integrado de Información sobre Desastres) y las noticias sobre inundaciones, crecidas repentinas, deslizamientos, flujos de lodo, vendavales, granizo y tornados.
3. Di si la ciudad está monitoreada por Cemaden (Centro Nacional de Monitoreo y Alertas de Desastres Naturales).
4. Hazme preguntas sobre mi terreno (talud, río cercano, fondo de valle, grietas, hasta dónde ha llegado el agua).
5. Elabora mi perfil: los 1 a 3 riesgos principales, el tiempo de aviso de cada uno y qué hacer, en este orden: no estar allí, salir a tiempo, resistir, volver a la normalidad.
Cita la fuente de cada dato y di cuándo no tengas certeza. Recuerda que una obra estructural requiere un ingeniero.
```

## Límites

- Material educativo. Las obras estructurales, los muros de contención y los refugios requieren un ingeniero con ART (Anotación de Responsabilidad Técnica).
- La Caja, el Búnker, la Caja Fuerte y la Central son **conceptos**: las imágenes se generaron con IA y no representan productos certificados.
- Ningún sensor casero predice tornados. En una emergencia: Bomberos 193, Defensa Civil 199, alertas por SMS al 40199.
- La lista completa para armar tu caja hoy está en la guía [Caminho Seguro](https://linnoff88-dev.github.io/arckhe-casaresiliente/guia/).

---

## Instalación técnica

No hay ningún programa: el proyecto es la página `guia/` (HTML estático, sin compilación) y el material de investigación.

| Carpeta | Contenido |
|---|---|
| `guia/` | la tesis en PT (`index.html`), EN (`en/`) y ES (`es/`); imágenes en `guia/assets/` |
| `fontes/` | material de partida (se queda solo en la máquina, fuera del repositorio) |
| `conteudo/imagens.json` | la escena de cada imagen de la página |
| `scripts/gerar-imagens.sh` | genera las imágenes que faltan con Codex `image_gen` (suscripción), 4 en paralelo |
| `scripts/capa-idiomas.sh` | versiones EN/ES de la portada, editando solo el texto |
| `PLANO.md` | plan de la tesis (el análisis del material de partida queda solo en la máquina) |

Para verlo localmente: ejecuta `python3 -m http.server 8000` en la raíz y abre `http://localhost:8000/guia/`.

## El proceso, de principio a fin

1. 🧠 Recibir los PDF iniciales y guardarlos en `fontes/` (26/11/2026).
2. ⚙️ Extraer el texto: `pdftotext -layout <pdf> <txt>`.
3. 🧠 Analizar (`ANALISE.md`) y planificar la tesis (`PLANO.md`).
4. ⚙️ Portadas de prueba: `capa/gerar-capas.sh`; Nei elige (portada A, 26/11/2026).
5. 🤖 Investigar las cifras con fuentes (subagente de investigación); solo se incluye lo que se haya confirmado.
6. ⚙️ Imágenes: `scripts/gerar-imagens.sh` y `scripts/capa-idiomas.sh`.
7. 🧠 Página PT en `guia/index.html`.
8. 🤖 Traducción EN/ES mediante el traductor central `arckhe-traduz`.
9. 🤖 Revisión independiente; correcciones.
10. 🧠 Commit + push (GitHub Pages mediante Actions), portal (`atualiza-portal`) y Telegram ARCKHÉ AI.TDS (`postar-telegram`).
11. 🧠 Video de la tesis; el embed se agrega en `#video` en los 3 idiomas.

## Aprendizaje continuo

Cuando me corrijan o me equivoque, la lección se añade en una línea al inicio de LESSONS.md.

## Lessons

(todavía ninguna)