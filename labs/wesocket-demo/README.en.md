# wesocket-demo (WebSocket Heartbeat Experiment)

[中文](./README.md)

> Original repository: [https://github.com/zcorw/wesocket-demo](https://github.com/zcorw/wesocket-demo)

## Overview

This repository is a WebSocket client/server experiment based on Node.js and [`ws`](https://github.com/websockets/ws). The server listens on local port 3000, the client sends a message after connecting, and the server sends Ping frames to check whether each connection responds with Pong frames.

> The repository keeps the original `wesocket-demo` spelling; the project demonstrates WebSocket behavior.

## Requirements

- Node.js 14 or later
- Yarn or npm

## Installation and Usage

Install dependencies:

```bash
yarn install
```

Start the server:

```bash
node server.js
```

Start the client in another terminal:

```bash
node client.js
```

The client connects to `ws://127.0.0.1:3000`, sends one text message, and prints received data. It attempts to reconnect six seconds after the connection closes.

## Files

```text
wesocket-demo/
├── server.js     # WebSocket server
├── client.js     # Client and reconnect logic
├── ping.js       # Server-side Ping/Pong state
├── msgUtils.js   # Buffer and object conversion experiment
├── sendUtils.js  # Unfinished send helper
└── package.json
```

## Current Limitations

- `package.json` has no start or test scripts;
- heartbeat timers are not cleared when a connection closes, and timeout errors may terminate the process;
- Pong handling resets counters without cancelling queued timers;
- `msgUtils.js` uses ES Modules while the runnable files use CommonJS;
- `sendUtils.js` is unfinished;
- authentication, a message protocol, rate limits, structured logging, and automated tests are missing.

## Possible Improvements

- Add npm scripts for the server, client, and tests;
- use one cancellable heartbeat timer and clean it up on `close` and `error`;
- standardize the module system and define a versioned message protocol;
- add connection-state management, exponential backoff, and structured logs;
- test multiple clients, disconnects, and heartbeat timeouts.

## License

[MIT](./package.json)
