# Backend Engineering / NestJS Growth

The NestJS projects form a deliberate progression. The earliest repository is a historical authentication experiment; later repositories add conventional layering, module boundaries, cross-cutting infrastructure, and product-level security concerns.

```text
Authentication Experiment
→ Structured CRUD
→ Modular Architecture
→ Production-oriented Backend
```

## 1. login

**Stage:** Early NestJS authentication experiment.

**Goal:** Learn how credentials, users, dependency injection, and token concepts fit into a small NestJS service.

**Architecture / technologies:** NestJS 7, TypeScript, Prisma, MySQL, password verification, and JWT concepts.

**What I was learning:** Framework composition, providers, database access, and the basic authentication request flow.

**What improved next:** The experiment proved individual ideas but did not yet establish a complete layered application. It should not be read as production-ready authentication; its historical design is retained as evidence of the learning stage.

**Original repository:** [zcorw/login](https://github.com/zcorw/login)

## 2. nest-form-server

**Stage:** Structured CRUD backend.

**Goal:** Build predictable create, read, update, and delete flows using NestJS conventions.

**Architecture / technologies:** NestJS 7, TypeORM, SQLite, modules, controllers, services, entities, and DTOs.

**What I was learning:** Separating transport, business operations, persistence models, and request shapes rather than concentrating behavior in a single prototype service.

**What improved compared with login:** The project introduced a more conventional layered structure and made CRUD responsibilities easier to locate and extend.

**Original repository:** [zcorw/nest-form-server](https://github.com/zcorw/nest-form-server)

## 3. news-server

**Stage:** Modular backend architecture.

**Goal:** Treat authentication and content management as cooperating application modules with shared infrastructure.

**Architecture / technologies:** NestJS 10, TypeORM, MySQL, JWT, Passport, Auth/User/Role modules, guards, pipes, filters, configuration, caching, rate limiting, and Helmet.

**What I was learning:** Module boundaries, authorization, validation, centralized configuration, exception handling, and operational concerns that cut across feature code.

**What improved compared with nest-form-server:** The design progressed beyond standardized CRUD to explicit feature boundaries and reusable platform policies.

**Original repository:** [zcorw/news-server](https://github.com/zcorw/news-server)

## 4. PasswdMan-server

**Stage:** Production-oriented NestJS backend.

**Goal:** Support the original PasswdMan product with authenticated password-vault and secure-note workflows.

**Architecture / technologies:** NestJS, TypeScript, JWT authentication, persistence, pagination and search, CSV import/export, application-layer encryption, rate limiting, Helmet, and Docker.

**What I was learning:** Applying architecture to real product flows while accounting for sensitive data, bulk data movement, deployment, and service-level safeguards.

**What improved compared with news-server:** Cross-cutting architecture became part of a complete domain application rather than an isolated backend exercise. The repository now identifies itself as the legacy v1 backend, superseded by PasswdMan2, but remains useful as the endpoint of this NestJS progression.

**Original repository:** [zcorw/PasswdMan-server](https://github.com/zcorw/PasswdMan-server)

## Progression in one view

| Project | Primary question | Architectural step |
| --- | --- | --- |
| login | How does authentication fit into NestJS? | Providers, persistence, and token concepts |
| nest-form-server | How should a CRUD service be structured? | Controller / service / entity / DTO layering |
| news-server | How do features and policies scale? | Modules, guards, validation, configuration, infrastructure |
| PasswdMan-server | How does the architecture serve a real product? | Security-sensitive workflows, data operations, and deployment |
