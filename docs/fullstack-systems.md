# Full-stack Systems

These projects show where previously separate skills began to operate as one system. The emphasis is not an exhaustive feature catalogue, but how product behavior, interfaces, APIs, data, infrastructure, and operational constraints meet.

## PasswdMan

### What problem does it solve?

The original PasswdMan provides a personal password vault and secure-note workflow with authenticated access, organization, search, and data import/export.

### What parts of the stack are involved?

- Vue 3 / TypeScript client with routing and client state
- NestJS / TypeScript API and persistent storage
- Authentication and protected resource access
- Docker-based service packaging

### What engineering concerns were involved?

Sensitive data handling shaped both sides of the API. The v1 client and server document an additional application-layer encryption exchange, while also making clear that it complements rather than replaces TLS. Pagination, search, CSV movement, rate limiting, and deployment broadened the work beyond basic CRUD.

### What earlier skills came together?

Reusable frontend workflows, authentication architecture, API contracts, data persistence, security boundaries, and deployment were combined into one product. Both repositories are now marked as the legacy first version and point to PasswdMan2.

### Repositories

- [PasswdMan-server](https://github.com/zcorw/PasswdMan-server)
- [PasswdMan-ui](https://github.com/zcorw/PasswdMan-ui)

## FlowLedger

### What problem does it solve?

FlowLedger models personal financial information across expenses, institutions, asset products, balances, currencies, exchange rates, and scheduled work. Its second iteration refocuses the domain around monthly asset snapshots, liabilities, and net-worth history.

### What parts of the stack are involved?

- v1 React / TypeScript web client
- v1 FastAPI services, PostgreSQL data, and Telegram-assisted entry
- v2 React frontend and FastAPI / SQLAlchemy / Alembic backend
- PostgreSQL, scheduled jobs, Docker Compose, reverse-proxy deployment, and automated tests in v2

### What engineering concerns were involved?

Financial domain modeling, multi-currency conversion, imports and exports, automation, migrations, auditability, backup, and iterative replacement of an earlier architecture all affect the system design.

### What earlier skills came together?

Frontend data workflows and charts were joined with API design, relational modeling, background automation, container deployment, and a later full-stack rewrite. FlowLedger is a Python/FastAPI line of work—not a NestJS project.

### Repositories

- [FlowLedger-server (v1, archived)](https://github.com/zcorw/FlowLedger-server)
- [FlowLedger-ui (v1, archived)](https://github.com/zcorw/FlowLedger-ui)
- [flow-ledger-2](https://github.com/zcorw/flow-ledger-2)

## AlignSpeak

### What problem does it solve?

AlignSpeak supports AI-assisted reading and speaking practice, including text-to-speech, speech recognition, word-level alignment feedback, and progressive masking for recitation.

### What parts of the stack are involved?

- React / Vite frontend
- FastAPI backend and PostgreSQL-backed services
- OpenAI API integration
- Audio input/output and speech-processing workflows
- Docker Compose and production deployment configuration

### What engineering concerns were involved?

The repository evidence points to account-backed learning workflows, API orchestration, asynchronous audio processing, AI-service integration, feedback presentation, and deployment. These concerns require coordination across the browser, backend services, data layer, and external AI capabilities.

### What earlier skills came together?

Browser interaction, real-time-feeling feedback, reusable interface design, backend APIs, persistence, authentication, infrastructure, and AI integration converge in a single learning product.

### Repository

[zcorw/AlignSpeak](https://github.com/zcorw/AlignSpeak)
