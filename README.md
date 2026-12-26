# 🎙️ ARA 4377 · Chronicler · Behind the Scenes

[![CI](https://github.com/allyxzs/ara4377/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4377/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4377/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4377/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4377/)

## About
A local-first, trilingual screen agent for **Behind the Scenes** in the **Chronicler** role. Run the day: timeline, welcome and plan B.

- 🎙️ Set diary
- 🎙️ Prop list
- 🎙️ Continuity
- 🎙️ Wrap party

## Screenshot
![ARA 4377 screenshot](docs/screenshot.png)

## Demo
![ARA 4377 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: it does not download or redistribute protected works.

## Development
Crystal is the primary language: the tested core lives in `src/ara4377.cr` with specs in `spec/ara4377_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
