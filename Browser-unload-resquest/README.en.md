# Browser-unload-resquest (Page-exit Request Experiment)

[中文](./README.md)

> Original repository: [https://github.com/zcorw/Browser-unload-resquest](https://github.com/zcorw/Browser-unload-resquest)

## Overview

This project compares several ways to send data while a page is closing or being left: `navigator.sendBeacon()`, Fetch with `keepalive`, and synchronous XMLHttpRequest. An Express server delays responses so browser behavior during page unloading can be observed.

> The repository keeps the original `resquest` spelling; the usual English spelling is `request`.

See [Description.md](./Description.md) for the original experiment notes.

## Installation and Usage

```bash
npm install
npm start
```

The server listens on port 3000 by default. Open:

```text
http://127.0.0.1:3000/html/1.html
```

The send button runs a synchronous request. Closing or leaving the page also invokes its unload handling. The server logs received requests and waits five seconds before responding, which makes browser behavior easier to compare.

## What the Demo Covers

- `navigator.sendBeacon()` for background POST data when no response body is needed;
- `fetch(..., { keepalive: true })` when Fetch options such as the request method are required;
- synchronous XMLHttpRequest as a blocking legacy comparison;
- `beforeunload` page-leave prompts;
- delayed Express routes for observing request completion.

## Project Structure

```text
Browser-unload-resquest/
├── public/html/1.html  # Browser experiment
├── routes/users.js     # GET, DELETE, and POST test routes
├── app.js              # Express application
├── bin/www             # HTTP server entry point
├── Description.md      # Original experiment notes
└── package.json
```

## Caveats

- Unload-time execution is limited, so request delivery alone should not be treated as proof that a business transaction completed;
- `sendBeacon` does not expose the response and has fewer configuration options than Fetch;
- synchronous XMLHttpRequest blocks the page and is included only for compatibility comparison;
- browsers control `beforeunload` prompt text;
- dependencies are old and this repository is an experiment, not production code.

## Possible Improvements

- Give each transport its own control and visible result;
- log request timestamps, connection state, and request IDs on the server;
- compare `pagehide` and `visibilitychange` lifecycle events;
- upgrade Express dependencies and remove unused generated routes and Jade views;
- add cross-browser automation with Playwright or a similar tool.
