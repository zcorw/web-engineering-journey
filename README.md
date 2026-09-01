# Web Engineering Journey

[简体中文](./README.zh-CN.md)

A documented journey from web fundamentals and reusable frontend engineering to backend architecture and full-stack systems.

## Overview

This repository connects work from several learning and engineering stages. It preserves small, source-level experiments in `labs/` and links to larger projects that retain their own repositories and Git history.

The point is progression: how an initial interest in browser and network behavior developed into reusable frontend abstractions, modular backend design, and systems that combine interfaces, APIs, data, security, infrastructure, and AI.

## Engineering Journey

```text
Web Fundamentals
       ↓
Reusable Frontend Engineering
       ↓
Backend Architecture
       ↓
Full-stack Systems
```

### 01 — Web Fundamentals

Browser APIs · Networking · Graphics · JavaScript internals

Small experiments made lower-level web behavior visible before frameworks hid the details. [Explore the labs →](./docs/fundamentals.md)

### 02 — Reusable Frontend Engineering

Components · Plugins · State history · Framework-independent DOM utilities

Repeated interface problems became reusable contracts and abstractions. [Follow the frontend progression →](./docs/frontend-engineering.md)

### 03 — Backend Architecture

NestJS · Layered CRUD · Modules · Authentication and authorization

Early API experiments grew into structured, modular, and security-conscious backend applications. [Follow the backend progression →](./docs/backend-engineering.md)

### 04 — Full-stack Systems

Product flows · Data models · Infrastructure · Security · AI integration

Frontend and backend concerns converged in complete applications such as PasswdMan, FlowLedger, and AlignSpeak. [Explore the systems →](./docs/fullstack-systems.md)

## Journey Summary

| Stage | Focus | Representative work | Evolution |
| --- | --- | --- | --- |
| Fundamentals | Browser / JavaScript / network | WebGL, CORS, WebSocket, z-redux | Understanding how the web works beneath frameworks |
| Frontend engineering | Reusable abstractions | vue-backtrack, element-form-dialog, drag-modal | From pages to reusable components and utilities |
| Backend engineering | NestJS architecture | login → news-server → PasswdMan-server | From API experiments to modular backend systems |
| Full-stack systems | Integrated applications | PasswdMan, FlowLedger, AlignSpeak | Combining frontend, backend, data, infrastructure, and AI |

## Representative Labs

- [CORS-test](./labs/CORS-test/) compares simple, preflighted, and credentialed cross-origin requests.
- [StaticServer](./labs/StaticServer/) explores Node.js streams, directory serving, and HTTP Range requests.
- [webgl](./labs/webgl/) studies primitives, transforms, and shaders without a framework layer.
- [z-redux](./labs/z-redux/) implements core store and reducer-composition ideas by hand.

The [fundamentals guide](./docs/fundamentals.md) explains every preserved lab and why it mattered.

## Reading the Journey

- [Technical timeline](./docs/timeline.md)
- [Lessons learned](./docs/lessons-learned.md)
- [Frontend engineering](./docs/frontend-engineering.md)
- [Backend engineering](./docs/backend-engineering.md)
- [Full-stack systems](./docs/fullstack-systems.md)

## Historical Code Notice

Earlier projects are intentionally preserved close to their original state. They represent the tools, assumptions, and engineering decisions of that stage rather than current production recommendations. Some use older frameworks or APIs and retain known limitations, historical naming, and uneven test coverage.

Each lab is independent. Read its local README before installing dependencies or running it. External projects remain in their original repositories and are linked only for context.
