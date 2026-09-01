# Web 工程成长轨迹

[English](./README.md)

这是一份从 Web 基础原理、可复用前端工程，逐步走向后端架构与全栈系统的工程成长记录。

## 仓库定位

本仓库串联了多个学习和工程阶段：`labs/` 保存可直接查看的小型实验源码；规模更大的独立项目只在文档中介绍和链接，继续保留各自的仓库与 Git 历史。

这里关注的不是技术名词的数量，而是工程思路如何变化：从观察浏览器和网络的底层行为，到抽象重复的前端问题，再到设计模块化后端，最终把界面、API、数据、安全、基础设施与 AI 组合成完整系统。

## 工程成长路线

```text
Web 基础与探索
      ↓
可复用前端工程
      ↓
后端架构
      ↓
全栈系统
```

### 01 — Web 基础与探索

浏览器 API · 网络 · 图形 · JavaScript 内部机制

在框架隐藏细节之前，通过小实验直接观察 Web 的底层行为。[查看基础实验 →](./docs/fundamentals.md)

### 02 — 可复用前端工程

组件 · 插件 · 操作历史 · 框架无关 DOM 工具

把反复出现的界面问题沉淀为可复用的接口与抽象。[查看前端成长线 →](./docs/frontend-engineering.md)

### 03 — 后端架构

NestJS · 分层 CRUD · 模块化 · 认证与授权

从早期 API 验证逐步发展到结构清晰、模块化并关注安全边界的后端应用。[查看后端成长线 →](./docs/backend-engineering.md)

### 04 — 全栈系统

产品流程 · 数据模型 · 基础设施 · 安全 · AI 集成

前端与后端能力最终汇合到 PasswdMan、FlowLedger 和 AlignSpeak 等完整应用中。[查看全栈系统 →](./docs/fullstack-systems.md)

## 成长路线摘要

| 阶段 | 关注点 | 代表项目 | 能力变化 |
| --- | --- | --- | --- |
| Web 基础 | 浏览器 / JavaScript / 网络 | WebGL、CORS、WebSocket、z-redux | 理解框架之下的 Web 运行方式 |
| 前端工程 | 可复用抽象 | vue-backtrack、element-form-dialog、drag-modal | 从页面实现走向组件、插件与工具 |
| 后端工程 | NestJS 架构 | login → news-server → PasswdMan-server | 从 API 实验走向模块化后端系统 |
| 全栈系统 | 集成应用 | PasswdMan、FlowLedger、AlignSpeak | 组合前端、后端、数据、基础设施与 AI |

## 代表性实验

- [CORS-test](./labs/CORS-test/)：比较简单请求、预检请求和携带凭据的跨域请求。
- [StaticServer](./labs/StaticServer/)：探索 Node.js 文件流、目录服务和 HTTP Range 请求。
- [webgl](./labs/webgl/)：在无框架环境下学习图元、变换和着色器。
- [z-redux](./labs/z-redux/)：手写 Store 和 Reducer 组合机制，理解 Redux 核心思路。

[基础实验文档](./docs/fundamentals.md)包含全部实验及其学习意义。

## 延伸阅读

- [技术时间轴](./docs/timeline.md)
- [工程经验演进](./docs/lessons-learned.md)
- [前端工程](./docs/frontend-engineering.md)
- [后端工程](./docs/backend-engineering.md)
- [全栈系统](./docs/fullstack-systems.md)

## 历史代码说明

早期项目有意尽量保留原始状态。它们记录的是当时使用的工具、假设和工程决策，而不是当前生产实践建议。部分代码使用旧版框架或 API，也保留了已知限制、历史命名和不完整的测试覆盖。

各实验彼此独立，运行前请先阅读目录内的 README。外部项目只用于说明成长关系，不会复制到本仓库。
