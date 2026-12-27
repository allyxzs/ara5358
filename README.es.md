# 🛡️ ARA 5358 · Guía · Límites Personales

[![CI](https://github.com/allyxzs/ara5358/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5358/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5358/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5358/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5358/)

## Acerca de
Agente local-first y trilingüe para **Límites Personales** en el rol de **Guía**. Registra momentos y arma la retrospectiva.

- 🛡️ Mapa de límites personales
- 🛡️ Diario de límites personales
- 🛡️ Preguntas sobre límites personales
- 🛡️ Próximos pasos en límites personales

## Captura
![ARA 5358 screenshot](docs/screenshot.png)

## Demostración
![ARA 5358 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Contenido educativo de bienestar: no diagnostica y no sustituye terapia ni atención profesional. En crisis, busca ayuda profesional o de emergencia.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5358.cr` with specs in `spec/ara5358_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
