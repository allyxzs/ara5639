# 🏖️ ARA 5639 · Curador · Seguridad en la Playa

[![CI](https://github.com/allyxzs/ara5639/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5639/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5639/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5639/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5639/)

## Acerca de
Agente local-first y trilingüe para **Seguridad en la Playa** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 🏖️ Mapa de seguridad en la playa
- 🏖️ Diario de seguridad en la playa
- 🏖️ Preguntas sobre seguridad en la playa
- 🏖️ Próximos pasos en seguridad en la playa

## Captura
![ARA 5639 screenshot](docs/screenshot.png)

## Demostración
![ARA 5639 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Orientación general y educativa: no sustituye servicios de emergencia ni autoridades oficiales. En una emergencia, llama al número de emergencia local.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5639.cr` with specs in `spec/ara5639_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
