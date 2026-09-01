# Technical Timeline

This is a coarse-grained progression, not a claim that each stage ended before the next began. Project creation years are included only where repository metadata provides them; the labs themselves were consolidated into this repository later, so they are shown as a stage rather than assigned invented dates.

```text
Web Fundamentals & Exploration
    ↓
Frontend Plugins & Components (2016–2024)
    ↓
Backend Experiments (2020–2021)
    ↓
Modular NestJS Applications (2024)
    ↓
Full-stack Systems (2024–2026)
```

## Web Fundamentals & Exploration

Canvas, browser lifecycle APIs, CORS, cross-window communication, Node.js automation and streams, SVG, WebGL, WebSocket behavior, and Redux internals were explored as small, direct experiments. Their [source remains under `labs/`](../labs/).

## Frontend Plugins & Components — 2016–2024

- **2016 — backScroll:** configurable jQuery pagination and infinite-scroll behavior.
- **2019 — react-return-frame:** composable navigation among React views inside a constrained frame.
- **2021 — access-route-plugin and element-form-dialog:** application permissions and repeatable enterprise form workflows.
- **2022 — vue-backtrack:** Undo/Redo and grouped array-operation history.
- **2023–2024 — drag-modal and text-select-trigger:** smaller, framework-independent DOM utilities.

The sequence is about abstraction depth: page behavior → components → plugins and state → browser-level utilities.

## Backend Experiments — 2020–2021

- **2020 — login:** early NestJS, Prisma, MySQL, and authentication concepts.
- **2021 — nest-form-server:** standard NestJS module/controller/service/entity/DTO CRUD structure.

## Modular NestJS Applications — 2024

- **2024 — news-server:** modules, roles, guards, validation, configuration, caching, and service safeguards.
- **2024 — PasswdMan-server:** those backend capabilities applied to the original password-manager product.

## Full-stack Systems — 2024–2026

- **2024 — PasswdMan v1:** Vue client and NestJS server joined around a security-sensitive product workflow.
- **2025–2026 — FlowLedger:** a FastAPI/React financial system, followed by a modern full-stack rewrite with clearer domain boundaries and broader operations and testing.
- **2026 — AlignSpeak:** React, FastAPI, data services, audio workflows, and AI integration combined for reading and speaking practice.

Creation years above come from GitHub repository metadata and describe repository history, not necessarily the complete period of development.
