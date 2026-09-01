# Lessons Learned

The value of these projects is the transition between approaches. Each section follows the same pattern: initial approach → limitation discovered → later approach.

## Frontend Abstraction

**Initial approach**

Implement the interaction where it was needed, then package a repeated page behavior as a framework-specific component or plugin.

**Limitation discovered**

Framework coupling can mix the reusable idea with rendering conventions, component lifecycle, and a particular application structure. A large component may also hide the actual contract being reused.

**Later approach**

Keep workflow components where the framework genuinely helps, but extract low-level interactions into focused, framework-independent utilities. The progression from backScroll and React/Vue components to drag-modal and text-select-trigger reflects this narrower separation.

## State Management

**Initial approach**

Keep state close to the UI and update it in response to events; reimplement a minimal Redux store to understand dispatch and subscriptions.

**Limitation discovered**

Complex editing is not just a current-value problem. Users expect operations to have history, boundaries, and reversible semantics, sometimes across more than one collection.

**Later approach**

Model operations explicitly. vue-backtrack records array changes, exposes Undo/Redo state, and coordinates histories across arrays. State becomes a reusable domain behavior instead of an incidental component detail.

## Authentication & Authorization

**Initial approach**

Use an early NestJS login experiment to connect password verification, users, persistence, dependency injection, and JWT concepts.

**Limitation discovered**

Authentication alone does not define who may access each feature, validate incoming data, or ensure policies are applied consistently across an application.

**Later approach**

Create explicit Auth, User, and Role modules; apply guards and DTO validation; centralize configuration; and make authorization an application boundary. PasswdMan then applied these concerns to real protected data workflows.

## Backend Architecture

**Initial approach**

Prove a backend concept in a small service or prototype.

**Limitation discovered**

As features accumulate, persistence, transport, validation, authorization, errors, configuration, and operations become difficult to reason about when their boundaries are implicit.

**Later approach**

```text
modules
→ configuration
→ validation
→ authorization
→ infrastructure concerns
```

The progression from login through nest-form-server and news-server to PasswdMan-server shows structure being added in response to application scale, not as ceremony detached from a problem.

## Full-stack Thinking

**Initial approach**

Treat frontend behavior, API experiments, and database access as separate learning targets.

**Limitation discovered**

A useful product crosses all of those boundaries. Interface choices shape API contracts; data models shape workflows; security affects both client and server; deployment and automation affect whether the system can operate reliably.

**Later approach**

Design around the complete flow:

- data modeling and persistence;
- frontend workflows and API contracts;
- authentication, authorization, and sensitive-data boundaries;
- deployment, migrations, monitoring-oriented endpoints, and backups;
- imports, exports, scheduled automation, and external integrations;
- AI and audio processing where they directly support the product goal.

PasswdMan, FlowLedger, and AlignSpeak demonstrate different combinations of these concerns. They also show that full-stack growth is not tied to one backend framework: later systems use FastAPI where that architecture fits the project.
