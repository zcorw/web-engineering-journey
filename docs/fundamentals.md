# Web Fundamentals & Exploration

These labs preserve the stage where isolated behaviors were studied directly. They are historical experiments, not a unified application or a set of current production templates.

## avater-cutter

**Focus**

Using Canvas as an interactive image workspace for dragging, scaling, rotating, and marking a crop region.

**What I explored**

- FileReader and local-image preview
- Canvas transforms, mouse coordinates, and layered masks
- The geometry and state needed by a small editor

**Why it mattered**

It connected browser graphics APIs with stateful interaction and showed why rendering state and input handling need clear boundaries.

**Source**

[Open the preserved lab](../labs/avater-cutter/)

## backScroll

**Focus**

Packaging infinite scrolling and AJAX pagination as an early reusable jQuery plugin.

**What I explored**

- Scroll thresholds and paginated requests
- Lifecycle callbacks for loading, rendering, and completion
- An unfinished navigation-state restoration experiment

**Why it mattered**

This was an early move from page-specific code toward a configurable interface that could be reused across pages.

**Source**

[Open the preserved lab](../labs/backScroll/) · [Original repository](https://github.com/zcorw/backScroll)

## Browser-unload-resquest

**Focus**

Comparing request behavior while a browser page is closing or navigating away.

**What I explored**

- `sendBeacon`, Fetch `keepalive`, and synchronous XMLHttpRequest
- `beforeunload` and the limits of page-exit execution
- Delayed Express responses for observing delivery behavior

**Why it mattered**

It made browser lifecycle constraints concrete and separated “a request was initiated” from “a business operation completed reliably.”

**Source**

[Open the preserved lab](../labs/Browser-unload-resquest/)

## CORS-test

**Focus**

Observing how browsers enforce cross-origin HTTP rules.

**What I explored**

- Simple and preflighted requests
- Request and response headers involved in CORS
- Credentialed requests and origin configuration

**Why it mattered**

The experiment established a practical model of browser security boundaries that later informed frontend/API integration.

**Source**

[Open the preserved lab](../labs/CORS-test/)

## screen-interaction

**Focus**

Synchronizing visual position between same-origin browser windows.

**What I explored**

- `BroadcastChannel` messaging
- Window and screen coordinate conversion
- Pop-up lifecycle and cross-window interaction

**Why it mattered**

It exposed the difference between document, viewport, window, and physical-screen coordinates, as well as the fragility of environment-dependent UI assumptions.

**Source**

[Open the preserved lab](../labs/screen-interaction/)

## spider-demo

**Focus**

Automating a site-specific extraction and download workflow with Node.js.

**What I explored**

- Fetching and parsing remote pages
- Coordinating downloads through aria2
- Notifications and task-oriented scripting

**Why it mattered**

It moved beyond browser UI code into automation, I/O coordination, and integration with external processes.

**Source**

[Open the preserved lab](../labs/spider-demo/)

## StaticServer

**Focus**

Building a small static HTTP server around Node.js file streams.

**What I explored**

- Streaming files instead of buffering whole responses
- Directory listings, MIME handling, and cache-related headers
- Byte ranges and partial-content responses

**Why it mattered**

Implementing protocol behavior directly made HTTP response semantics and streaming tradeoffs easier to understand.

**Source**

[Open the preserved lab](../labs/StaticServer/)

## svg-demo

**Focus**

Representing rule nodes, condition nodes, and connections as SVG graphics.

**What I explored**

- SVG.js shapes and groups
- Anchors and connecting-line geometry
- Structuring an interactive node diagram

**Why it mattered**

The lab linked data relationships to a visual coordinate system, a foundation for richer editors and diagramming interfaces.

**Source**

[Open the preserved lab](../labs/svg-demo/)

## webgl

**Focus**

Learning the WebGL rendering pipeline through points, primitives, transforms, and shaders.

**What I explored**

- Buffers and `drawArrays` modes
- Translation, rotation, and scaling matrices
- Vertex and fragment shader effects

**Why it mattered**

It revealed the explicit data flow behind GPU rendering rather than treating graphics as a high-level drawing API.

**Source**

[Open the preserved lab](../labs/webgl/)

## wesocket-demo

**Focus**

Testing bidirectional WebSocket connections and heartbeat behavior with Node.js and `ws`.

**What I explored**

- Client/server connection and message flow
- Ping/Pong liveness checks
- Reconnection and connection-state edge cases

**Why it mattered**

It introduced long-lived connection concerns that request/response HTTP code does not need to manage.

**Source**

[Open the preserved lab](../labs/wesocket-demo/)

## z-redux

**Focus**

Reimplementing a small part of Redux to understand state-container mechanics.

**What I explored**

- `createStore`, dispatch, subscriptions, and reducer replacement
- `combineReducers` and state composition
- Connecting a minimal store implementation to a React demo

**Why it mattered**

Building the mechanism by hand clarified unidirectional data flow and made later state abstractions less framework-magical.

**Source**

[Open the preserved lab](../labs/z-redux/)
